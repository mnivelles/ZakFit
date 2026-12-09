//
//  CiqualFoodAPIFailure.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 01/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import Foundation

extension CiqualFoodAPI {
  enum Failure: DomainAPIError {
    case invalidResponse
    case badStatus(Int, String)
    case encoding(Error)
    case decoding(Error)
    
    var errorDescription: String? {
      switch self {
      case .invalidResponse:
        return "La communication avec le serveur a échoué._PLC"
        
      case .badStatus(_, let reason):
        if reason == "The search term must be at least 2 characters long, excluding spaces" {
          return "Le terme recherché doit comporter au moins 2 caractères, espaces non compris._PLC"
        } else if reason == "User not authenticated." {
          return "Tu n'es pas connecté_PLC"
        } else {
          return "Une erreur inconnue est survenue._PLC"
        }
        
      case .encoding, .decoding:
        return "Impossible de traiter les données des aliments._PLC"
      }
    }
  }
}
