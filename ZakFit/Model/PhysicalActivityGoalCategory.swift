//
//  PhysicalActivityGoalCategory.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 07/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

extension PhysicalActivityGoal {
  
  enum Category: String, Codable, Identifiable, CaseIterable {
    case trainingFrequency = "training_frequency"
    case burnedCalories = "burned_calories"
    case sessionDuration = "session_duration"
    
    var id: String {
      rawValue
    }
    
    var name: String {
      switch self {
      case .trainingFrequency:
        "Fréquence d'entraînement_PLC"
      case .burnedCalories:
        "Calories brûlées_PLC"
      case .sessionDuration:
        "Durée des séances_PLC"
      }
    }
  }
}
