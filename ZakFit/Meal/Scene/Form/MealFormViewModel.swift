//
//  MealFormViewModel.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 01/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

@Observable
final class MealFormViewModel {
  
  var category: Meal.Category
  var dateTime: Date
  var foodItems: [MealFormViewModel.FoodItem]
  
  var isSearchFoodPresented: Bool
  
  var warningMessage: String?
  var isLoading: Bool
  
  private let userStore: UserStore
  private let close: () -> Void
  private let mealClient: MealAPI.Client
  
  init(userStore: UserStore,
       close: @escaping () -> Void) {
    self.category = .breakfast
    self.dateTime = .now
    self.foodItems = []
    
    self.isSearchFoodPresented = false
    
    self.warningMessage = nil
    self.isLoading = false
    
    self.userStore = userStore
    self.close = close
    self.mealClient = .init()
  }
  
  var totalKilocalories: UInt16 {
    foodItems.reduce(0) { partialResult, item in
      var kcal: UInt16 = 0
      
      switch item {
      case .ciqual(let ciqual):
        if let kcalPer100g = ciqual.kilocaloriesPer100g {
          let kcalDouble = NutritionUtils.getKilocalories(quantityInGrams: Double(ciqual.quantityInGrams),
                                                         kcalPer100g: kcalPer100g)
          
          let rounded = kcalDouble.rounded(.up)
          if rounded < Double(UInt16.max) {
            kcal = UInt16(rounded)
          }
        }
      case .custom(let customFoodItem):
        kcal = customFoodItem.energyInKilocalories
      }
      
      return partialResult + kcal
    }
  }
  
  var totalCarbohydrates: Double {
    foodItems.reduce(0) { partialResult, item in
      var carb: Double = 0
      
      if case .ciqual(let ciqual) = item {
        if let carbohydratesPer100g = ciqual.carbohydratesPer100g {
          carb = NutritionUtils.getCarbohydrates(quantityInGrams: Double(ciqual.quantityInGrams),
                                                 carbohydratesPer100g: carbohydratesPer100g)
        }
      }
      
      return partialResult + carb
    }
  }
  
  var totalFat: Double {
    foodItems.reduce(0) { partialResult, item in
      var fat: Double = 0
      
      if case .ciqual(let ciqual) = item {
        if let fatPer100g = ciqual.fatPer100g {
          fat = NutritionUtils.getFat(quantityInGrams: Double(ciqual.quantityInGrams),
                                      fatPer100g: fatPer100g)
        }
      }
      
      return partialResult + fat
    }
  }
  
  var totalProteins: Double {
    foodItems.reduce(0) { partialResult, item in
      var proteins: Double = 0
      
      if case .ciqual(let ciqual) = item {
        if let proteinsPer100g = ciqual.proteinsPer100g {
          proteins = NutritionUtils.getProteins(quantityInGrams: Double(ciqual.quantityInGrams),
                                                proteinsPer100g: proteinsPer100g)
        }
      }
      
      return partialResult + proteins
    }
  }
  
  func closeForm() {
    close()
  }
  
  func showSearchFoodItem() {
    isSearchFoodPresented = true
  }
  
  func addCiqualFood(_ food: CiqualFoodAPI.FoodResponse) {
    foodItems.append(.ciqual(.init(food: food)))
    
    isSearchFoodPresented = false
  }
  
  func addCustomFood(name: String) {
    foodItems.append(.custom(.init(name: name)))

    isSearchFoodPresented = false
  }
  
  func removeFoodItems(atOffsets offsets: IndexSet) {
    foodItems.remove(atOffsets: offsets)
  }
  
  func createMeal() {
    warningMessage = nil
    isLoading = true
    
    defer {
      isLoading = false
    }
    
    guard let token = userStore.token else {
      warningMessage = "Tu n'es pas connecté. Tu ne peux pas créer d'activité._PLC"
      return
    }
    
    var ciqualItems: [MealAPI.MealRequest.CiqualFoodItem] {
      foodItems.compactMap {
        guard case .ciqual(let item) = $0 else {
          return nil
        }
        
        return MealAPI.MealRequest.CiqualFoodItem(ciqualFoodID: item.id,
                                                  quantityInGrams: item.quantityInGrams)
      }
    }
    
    var customItems: [MealAPI.MealRequest.CustomFoodItem] {
      foodItems.compactMap {
        guard case .custom(let item) = $0 else {
          return nil
        }
        
        return MealAPI.MealRequest.CustomFoodItem(
          name: item.name,
          quantityUnit: item.quantityUnit,
          quantityInGrams: item.quantityInGrams,
          quantityInUnit: item.quantityInUnit,
          energyInKilocalories: item.energyInKilocalories
        )
      }
    }
    
    let payload = MealAPI.MealRequest(category: category,
                                      dateTime: dateTime,
                                      ciqualFoods: ciqualItems,
                                      customFoods: customItems)
    
    Task {
      do {
        try await mealClient.create(payload,
                                    token: token)
        
        close()
      } catch {
        warningMessage = error.localizedDescription
      }
    }
  }
}

extension MealFormViewModel {
  
  enum FoodItem: Identifiable {
    case ciqual(CiqualFoodItem)
    case custom(CustomFoodItem)
    
    var id: UUID {
      switch self {
      case .ciqual(let item):
        return item.id
      case .custom(let item):
        return item.id
      }
    }
  }
}

extension MealFormViewModel {
  
  struct CiqualFoodItem: Identifiable {
    let id: UUID
    let ciqualCode: String
    let name: String
    let category: String
    let kilocaloriesPer100g: Double?
    let proteinsPer100g: Double?
    let carbohydratesPer100g: Double?
    let fatPer100g: Double?
    var quantityInGrams: UInt16
    
    init(food: CiqualFoodAPI.FoodResponse) {
      self.id = food.id
      self.ciqualCode = food.ciqualCode
      self.name = food.name
      self.category = food.category
      self.kilocaloriesPer100g = food.kilocaloriesPer100g
      self.proteinsPer100g = food.proteinsPer100g
      self.carbohydratesPer100g = food.carbohydratesPer100g
      self.fatPer100g = food.fatPer100g
      self.quantityInGrams = 100
    }
  }
}

extension MealFormViewModel {
  
  struct CustomFoodItem: Identifiable {
    let id = UUID()
    let name: String
    var quantityUnit: Meal.QuantityUnit
    var quantityInGrams: UInt16
    var quantityInUnit: UInt16
    var energyInKilocalories: UInt16
    
    init(name: String) {
      self.name = name
      self.quantityUnit = .unit
      self.quantityInGrams = 100
      self.quantityInUnit = 1
      self.energyInKilocalories = 100
    }
  }
}
