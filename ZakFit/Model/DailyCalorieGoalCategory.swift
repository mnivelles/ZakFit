//
//  DailyCalorieGoalCategory.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 04/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

extension DailyCalorieGoal {
  
  enum Category: String, Codable, Identifiable, CaseIterable {
    case automatic
    case custom
    
    var id: String {
      rawValue
    }
    
    var name: String {
      switch self {
      case .automatic:
        "Automatique_PLC"
      case .custom:
        "Personnalisé_PLC"
      }
    }
  }
}
