//
//  MealDetailViewModel.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 04/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

@Observable
final class MealDetailViewModel {
  
  private(set) var meal: MealAPI.MealSummaryResponse?
  private(set) var foodItems: [MealDetailViewModel.FoodItem]
  
  var warningMessage: String?
  private let mealClient: MealAPI.Client
  
  private let mealID: UUID
  private let userStore: UserStore
  
  init(id: UUID, userStore: UserStore) {
    self.meal = nil
    self.foodItems = []
    
    self.warningMessage = nil
    self.mealClient = .init()
    
    self.mealID = id
    self.userStore = userStore
  }
  
  func fetchMeal() async {
    meal = nil
    
    guard let token = userStore.token else {
      return
    }
    
    do {
      meal = try await mealClient.fetchMealSummary(id: mealID,
                                                   token: token)
    } catch {
    }
  }
  
  func fetchFoodItems() async {
    warningMessage = nil
    foodItems = []
    
    guard let token = userStore.token else {
      warningMessage = "Tu n'es pas connecté._PLC"
      return
    }
    
    do {
      let response = try await mealClient.fetchMealFoodItems(id: mealID,
                                                             token: token)
      
      let ciqualItems = response.ciqualItems.map { MealDetailViewModel.FoodItem.ciqual($0) }
      let customItems = response.customItems.map { MealDetailViewModel.FoodItem.custom($0) }
      
      let all = (ciqualItems + customItems).sorted(by: { $0.name.localizedCaseInsensitiveCompare($1.name) == .orderedAscending })
      
      foodItems = all
    } catch {
      warningMessage = error.localizedDescription
    }
  }
}

extension MealDetailViewModel {
  
  enum FoodItem: Identifiable {
    case ciqual(MealAPI.MealFoodItemsResponse.CiqualMealFoodItem)
    case custom(MealAPI.MealFoodItemsResponse.CustomMealFoodItem)
    
    var id: UUID {
      switch self {
      case .ciqual(let ciqualMealFoodItem):
        return ciqualMealFoodItem.id
      case .custom(let customMealFoodItem):
        return customMealFoodItem.id
      }
    }
    
    var name: String {
      switch self {
      case .ciqual(let ciqualMealFoodItem):
        return ciqualMealFoodItem.name
      case .custom(let customMealFoodItem):
        return customMealFoodItem.name
      }
    }
  }
}
