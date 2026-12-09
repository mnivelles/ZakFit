//
//  DailyMacronutrientGoalAPIFailure.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 04/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import Foundation

extension DailyMacronutrientGoalAPI {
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
        return "Impossible de traiter les données de l'objectif de macronutriments._PLC"
      }
    }
    
    private func localizedMessage(code: Int, reason: String) -> String {
      switch reason {
      case "User not authenticated.":
        return "Tu n'es pas connecté_PLC"
      case "Daily macronutrient goal not found":
        return "L'objectif de macrunutriment est introuvable_PLC"
      case "Invalid category parameter":
        return "La catégorie du macronutriment est invalide_PLC"
      default:
        return "Une erreur inconnue est survenue_PLC"
      }
    }
  }
}
