//
//  AuthenticationAPIClientError.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 23/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//

import Foundation

extension AuthAPI {
  enum Failure: DomainAPIError {
    case invalidResponse
    case badStatus(Int, String)
    case encoding(Error)
    case decoding(Error)
    
    var errorDescription: String? {
      switch self {
      case .invalidResponse:
        return "La communication avec le serveur d'authentification a échoué."
        
      case .badStatus(let code, let reason):
        return localizedMessage(code: code, reason: reason)
        
      case .encoding, .decoding:
        return "Impossible de traiter les informations de connexion."
      }
    }
    
    private func localizedMessage(code: Int, reason: String) -> String {
      if code == 400 {
        if reason == "Unable to create account" {
          return "Impossible de créer un compte"
        } else {
          return "Les informations saisies sont invalides. Vérifie les différents champs."
        }
      }
      
      switch reason {
      case "User not authenticated.":
        return "Tu n'es pas connecté"
      case "Invalid credentials":
        return "Identifiants non valides"
      default:
        return "Une erreur inconnue est survenue"
      }
    }
  }
}
