//
//  MealAPIDTO.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 02/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import Foundation

extension MealAPI {
  struct MealRequest: Encodable {
    let category: Meal.Category
    let dateTime: Date
    let ciqualFoods: [MealRequest.CiqualFoodItem]
    let customFoods: [MealRequest.CustomFoodItem]
    
    struct CiqualFoodItem: Encodable {
      let ciqualFoodID: UUID
      let quantityInGrams: UInt16
    }
    
    struct CustomFoodItem: Encodable {
      let name: String
      var quantityUnit: Meal.QuantityUnit
      var quantityInGrams: UInt16
      var quantityInUnit: UInt16
      var energyInKilocalories: UInt16?
    }
  }
  
  struct MealResponse: Decodable {
    let id: UUID
    let category: Meal.Category
    let dateTime: Date
    let ciqualFoods: [MealResponse.CiqualFoodItem]
    let customFoods: [MealResponse.CustomFoodItem]
    
    struct CiqualFoodItem: Decodable {
      let id: UUID
      let ciqualFoodID: UUID
      let ciqualCode: String
      let name: String
      let category: String
      let quantityInGrams: UInt16
      let kilocaloriesPer100g: Double?
      let proteinsPer100g: Double?
      let carbohydratesPer100g: Double?
      let fatPer100g: Double?
    }
    
    struct CustomFoodItem: Decodable {
      let id: UUID
      let name: String
      let energyInKilocalories: UInt16?
      let quantityUnit: Meal.QuantityUnit
      let quantity: UInt16
    }
  }
  
  struct DayMealSummaryResponse: Decodable {
    let date: Date
    let mealCount: UInt16
    let kilocalories: UInt16
    let carbohydrates: Double
    let fat: Double
    let proteins: Double
  }
  
  struct MealSummaryResponse: Decodable {
    let id: UUID
    let dateTime: Date
    let category: Meal.Category
    let kilocalories: UInt16
    let carbohydrates: Double
    let fat: Double
    let proteins: Double
  }
  
  struct MealFoodItemsResponse: Decodable {
    let ciqualItems: [MealFoodItemsResponse.CiqualMealFoodItem]
    let customItems: [MealFoodItemsResponse.CustomMealFoodItem]
    
    struct CiqualMealFoodItem: Decodable {
      let id: UUID
      let name: String
      let category: String
      let quantityInGrams: UInt16
      let kilocalories: UInt16
      let carbohydrates: Double
      let fat: Double
      let proteins: Double
    }
    
    struct CustomMealFoodItem: Decodable {
      let id: UUID
      let name: String
      let quantity: UInt16
      let quantityUnit: Meal.QuantityUnit
      let kilocalories: UInt16
    }
  }
}
