//
//  CiqualFoodAPIDTO.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 01/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import Foundation

extension CiqualFoodAPI {
  struct FoodResponse: Decodable {
    let id: UUID
    let ciqualCode: String
    let name: String
    let category: String
    let kilocaloriesPer100g: Double?
    let proteinsPer100g: Double?
    let carbohydratesPer100g: Double?
    let fatPer100g: Double?
  }
}
