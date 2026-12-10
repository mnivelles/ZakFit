
//
//  PhysicalActivityLevel.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 04/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

enum PhysicalActivityLevel: String, Codable, Identifiable, CaseIterable {
  case sedentary
  case lightlyActive = "lightly_active"
  case moderatelyActive = "moderately_active"
  case veryActive = "very_active"
  case extraActive = "extra_active"
  
  var id: String {
    rawValue
  }
  
  var multiplier: Double {
    switch self {
    case .sedentary:
      return 1.2
    case .lightlyActive:
      return 1.375
    case .moderatelyActive:
      return 1.55
    case .veryActive:
      return 1.725
    case .extraActive:
      return 1.9
    }
  }
  
  var name: String {
    switch self {
    case .sedentary:
      "Sédentaire"
    case .lightlyActive:
      "Légèrement actif"
    case .moderatelyActive:
      "Modérément actif"
    case .veryActive:
      "Très actif"
    case .extraActive:
      "Extrêmement actif"
    }
  }
  
  var description: String {
    switch self {
    case .sedentary:
      "Peu ou pas d'exercice, travail de bureau"
    case .lightlyActive:
      "Exercice léger 1 à 3 jours par semaine"
    case .moderatelyActive:
      "Exercice modéré 3 à 5 jours par semaine"
    case .veryActive:
      "Exercice intense 6 à 7 jours par semaine"
    case .extraActive:
      "Exercice très intense et travail physique, ou entraînement deux fois par jour"
    }
  }
}
