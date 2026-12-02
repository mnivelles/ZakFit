//
//  FoodItemSearchViewModel.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 01/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

@Observable
final class FoodItemSearchViewModel {
  
  var searchText: String
  var category: String?
  var isSearchPresented: Bool
  
  var warningMessage: String?
  
  private(set) var categories: [String]
  private let ciqualFoodClient: CiqualFoodAPI.Client
  
  private(set) var foods: [CiqualFoodAPI.FoodResponse]
  
  private var searchTask: Task<Void, Never>?
  private(set) var isLoading: Bool
  
  private let userStore: UserStore
  private let close: () -> Void
  
  private let onAddCiqualFood: (CiqualFoodAPI.FoodResponse) -> Void
  private let onAddCustomFood: (String) -> Void
  
  static let debounceSeconds: Double = 700
  
  init(userStore: UserStore,
       close: @escaping () -> Void,
       onAddCiqualFood: @escaping (CiqualFoodAPI.FoodResponse) -> Void,
       onAddCustomFood: @escaping (String) -> Void) {
    self.searchText = ""
    self.category = nil
    self.isSearchPresented = true
    
    self.warningMessage = nil
    
    self.categories = []
    self.ciqualFoodClient = .init()
    
    self.foods = []
    
    self.searchTask = nil
    self.isLoading = false
    
    self.userStore = userStore
    self.close = close
    
    self.onAddCiqualFood = onAddCiqualFood
    self.onAddCustomFood = onAddCustomFood
    
    fetchCategories()
  }
  
  func closeSearch() {
    close()
  }
  
  func addCiqualFood(_ food: CiqualFoodAPI.FoodResponse) {
    onAddCiqualFood(food)
  }
  
  func addCustomFood() {
    let trimmed = searchText.trimmed.prefix(Constraints.Meal.Food.Name.length.upperBound)
    
    guard trimmed.isNotEmpty else {
      warningMessage = "Un aliment vide ne peut pas être ajouté"
      return
    }
    
    onAddCustomFood(String(trimmed))
  }
  
  func fetchFoods() {
    // Annule la recherche précédente
    searchTask?.cancel()
    
    searchTask = Task { [weak self] in
      do {
        try await Task.sleep(for: .milliseconds(FoodItemSearchViewModel.debounceSeconds))
      } catch {
        // Le debounce a été annulé
        return
      }
      
      guard !Task.isCancelled,
            let self else {
        return
      }
      
      await self.performFetchFoods()
    }
  }
  
  private func performFetchFoods() async {
    warningMessage = nil
    
    guard let token = userStore.token else {
      warningMessage = "Tu n'es pas connecté. Tu ne peux pas récupérer les catégories._PLC"
      return
    }
    
    isLoading = true
    
    defer {
      isLoading = false
    }
    
    do {
      let result = try await ciqualFoodClient.fetchAll(
        searchText: searchText,
        category: category,
        token: token
      )
      
      // Empêche une ancienne recherche de modifier les résultats
      guard !Task.isCancelled else {
        return
      }
      
      foods = result
    } catch is CancellationError {
      // Requête annulée
      
    } catch {
      guard !Task.isCancelled else {
        return
      }
      
      if searchText.isEmpty {
        return
      }
      
      warningMessage = error.localizedDescription
    }
  }
  
  func cancelSearch() {
    searchTask?.cancel()
    searchTask = nil
  }
  
  private func fetchCategories() {
    warningMessage = nil
    categories = []
    
    guard let token = userStore.token else {
      warningMessage = "Tu n'es pas connecté. Tu ne peux pas récupérer les catégories._PLC"
      return
    }
    
    Task {
      do {
        categories = try await ciqualFoodClient.fetchCategories(token: token)
      } catch {
        warningMessage = "Les catégories n'ont été récupérées"
      }
    }
  }
}
