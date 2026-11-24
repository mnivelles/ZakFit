//
//  PersonGender.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 21/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

enum PersonGender: String, Codable, Identifiable, CaseIterable {
  case man
  case woman
  case other
  
  var id: String {
    rawValue
  }
  
  var name: String {
    switch self {
    case .man:
      "Homme_PLC"
    case .woman:
      "Femme_PLC"
    case .other:
      "Autre_PLC"
    }
  }
}
