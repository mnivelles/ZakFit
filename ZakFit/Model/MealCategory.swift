//
//  MealCategory.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 30/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

extension Meal {
  
  enum Category: String, Codable, Identifiable, CaseIterable {
    case breakfast
    case lunch
    case dinner
    case snack
    
    var id: String {
      rawValue
    }
    
    var name: String {
      switch self {
      case .breakfast:
        "Petit-déjeuner_PLC"
      case .lunch:
        "Déjeuner_PLC"
      case .dinner:
        "Dîner_PLC"
      case .snack:
        "Collation_PLC"
      }
    }
  }
}
