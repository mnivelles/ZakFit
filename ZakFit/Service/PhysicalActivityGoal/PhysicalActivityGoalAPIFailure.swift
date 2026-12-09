//
//  DailyCalorieGoalAPIFailure.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 04/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import Foundation

extension PhysicalActivityGoalAPI {
  enum Failure: DomainAPIError {
    case invalidResponse
    case badStatus(Int, String)
    case encoding(Error)
    case decoding(Error)
    
    var errorDescription: String? {
      switch self {
      case .invalidResponse:
        return "La communication avec le serveur a échoué._PLC"
        
      case .badStatus(let code, let reason):
        return localizedMessage(code: code, reason: reason)
        
      case .encoding, .decoding:
        return "Impossible de traiter les données des objectifs._PLC"
      }
    }
    
    private func localizedMessage(code: Int, reason: String) -> String {
      if code == 400 {
        if reason.contains("targetValue") {
          return "Le valeur chosie est incorrecte_PLC"
        }
      } else if reason == "User not authenticated." {
        return "Tu n'es pas connecté_PLC"
      } else if reason == "Physical activity goal not found" {
        return "L'objectif d'activité physique est introuvable_PLC"
      }
      
      return "Une erreur inconnue est survenue_PLC"
    }
  }
}
