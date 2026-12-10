//
//  HealthGoal.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 10/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

enum HealthGoal: String, Codable, Identifiable, CaseIterable {
  case massLoss = "mass_loss"
  case muscleGain = "muscle_gain"
  case massMaintenance = "mass_maintenance"
  
  var id: String {
    rawValue
  }
  
  var name: String {
    switch self {
    case .massLoss:
      "Perte de masse_PLC"
    case .muscleGain:
      "Prise de masse musculaire_PLC"
    case .massMaintenance:
      "Maintien de masse_PLC"
    }
  }
}
