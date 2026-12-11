//
//  DietaryPreference.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 20/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import Foundation

enum DietaryPreference: String, Codable, Identifiable, CaseIterable {
  case vegetarianDiet = "vegetarian_diet"
  case lowAddedSugars = "low_added_sugars"
  case lowSalt = "low_salt"
  case highIron = "high_iron"
  case highFiber = "high_fiber"
  case highProtein = "high_protein"
  
  var id: String {
    rawValue
  }
  
  var name: String {
    switch self {
    case .vegetarianDiet:
      "Régime végétarien"
    case .lowAddedSugars:
      "Faible en sucres ajoutés"
    case .lowSalt:
      "Faible en sel"
    case .highIron:
      "Riche en fer"
    case .highFiber:
      "Riche en fibres"
    case .highProtein:
      "Riche en protéines"
    }
  }
}
