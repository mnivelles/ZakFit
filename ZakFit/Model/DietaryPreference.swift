//
//  DietaryPreference.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 20/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import Foundation

enum DietaryPreference: String, Codable, Identifiable, CaseIterable {
  case vegetarianDiet
  case lowAddedSugars
  case lowSalt
  case highIron
  case highFiber
  case highProtein
  
  var id: String {
    rawValue
  }
  
  var name: String {
    rawValue.capitalized
  }
}
