//
//  WorkoutAPIFailure.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 26/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import Foundation

extension WorkoutAPI {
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
        if reason == "User not authenticated." {
          return "Tu n'es pas connecté_PLC"
        }
        
        return "Une erreur inconnue est survenue._PLC"
        
      case .encoding, .decoding:
        return "Impossible de traiter les données des activités._PLC"
      }
    }
  }
}
