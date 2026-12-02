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
}
