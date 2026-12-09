//
//  DailyCalorieGoalAPIFailure.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 04/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import Foundation

extension DailyCalorieGoalAPI {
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
        return "Impossible de traiter les données de l'objectif de calorie quotidien._PLC"
      }
    }
    
    private func localizedMessage(code: Int, reason: String) -> String {
      if code == 400 {
        if reason.contains("customEnergyInKilocalories") {
          return "Le nombre de calories personnalisé est invalide_PLC"
        }
      }
      
      switch reason {
      case "User not authenticated.":
        return "Tu n'es pas connecté_PLC"
      case "A daily calorie goal already exists for this user":
        return "Un objectif de calorie quotidien existe déjà pour cet utilisateur_PLC"
      case "Daily calorie goal not found":
        return "L'objectif de calorie quotidien de l'utilisateur est introuvable_PLC"
      default:
        return "Une erreur inconnue est survenue_PLC"
      }
    }
  }
}
