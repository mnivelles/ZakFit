//
//  PersonGender.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 21/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

enum PersonGender: String, Codable, Identifiable, CaseIterable {
  case male
  case female
  case other
  
  var id: String {
    rawValue
  }
  
  var name: String {
    switch self {
    case .male:
      "Homme_PLC"
    case .female:
      "Femme_PLC"
    case .other:
      "Autre_PLC"
    }
  }
}
