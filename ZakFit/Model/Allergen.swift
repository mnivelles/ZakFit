//
//  Allergen.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 20/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import Foundation

enum Allergen: String, Codable, Identifiable, CaseIterable {
  case cerealsContainingGluten = "cereals_containing_gluten"
  case crustaceans
  case eggs
  case fish
  case peanuts
  case soybeans
  case milk
  case nuts
  case celery
  case mustard
  case sesameSeeds = "sesame_seeds"
  case sulphurDioxideAndSulphites = "sulphur_dioxide_and_sulphites"
  case lupin
  case molluscs
  
  var id: String {
    rawValue
  }

  var name: String {
    switch self {
    case .cerealsContainingGluten:
      "Céréales contenant du gluten"
    case .crustaceans:
      "Crustacés"
    case .eggs:
      "Œufs"
    case .fish:
      "Poissons"
    case .peanuts:
      "Arachides"
    case .soybeans:
      "Soja"
    case .milk:
      "Lait"
    case .nuts:
      "Fruits à coque"
    case .celery:
      "Céleri"
    case .mustard:
      "Moutarde"
    case .sesameSeeds:
      "Graines de sésame"
    case .sulphurDioxideAndSulphites:
      "Anhydride sulfureux et sulfites"
    case .lupin:
      "Lupin"
    case .molluscs:
      "Mollusques"
    }
  }
}
