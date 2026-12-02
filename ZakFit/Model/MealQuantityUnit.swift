//
//  MealQuantityUnit.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 01/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

extension Meal {
  
  enum QuantityUnit: String, Codable, Identifiable, CaseIterable {
    case gram
    case unit
    
    var id: String {
      rawValue
    }
    
    var name: String {
      switch self {
      case .gram:
        "g_PLC"
      case .unit:
        "unité_PLC"
      }
    }
  }
}
