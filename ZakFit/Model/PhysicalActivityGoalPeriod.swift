//
//  PhysicalActivityGoalPeriod.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 07/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

extension PhysicalActivityGoal {
  
  enum Period: String, Codable, Identifiable, CaseIterable {
    case daily
    case weekly
    case monthly
    case session
    
    var id: String {
      rawValue
    }
    
    var name: String {
      switch self {
      case .daily:
        "jour_PLC"
      case .weekly:
        "semaine_PLC"
      case .monthly:
        "mois_PLC"
      case .session:
        "séance_PLC"
      }
    }
    
    static let trainingFrequencyPeriods: [Period] = [.daily, .weekly, .monthly]
    
    static let burnedCaloriesPeriods: [Period] = [.session, .daily, .weekly, .monthly]
    
    static let sessionDurationPeriods: [Period] = [.daily, .weekly, .monthly]
  }
}

