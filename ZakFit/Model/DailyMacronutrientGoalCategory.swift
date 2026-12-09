//
//  DailyMacronutrientGoalCategory.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 09/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

extension DailyMacronutrientGoal {
  
  enum Category: String, Codable, Identifiable, CaseIterable {
    case proteins
    case carbohydrates
    case fat
    
    var id: String {
      rawValue
    }
    
    var name: String {
      switch self {
      case .proteins:
        "Protéines_PLC"
      case .carbohydrates:
        "Glucides_PLC"
      case .fat:
        "Lipides_PLC"
      }
    }
  }
}
