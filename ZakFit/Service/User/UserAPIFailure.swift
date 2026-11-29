//
//  UserAPIFailure.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 27/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import Foundation

extension UserAPI {
  enum Failure: DomainAPIError {
    case invalidResponse
    case badStatus(Int, String)
    case encoding(Error)
    case decoding(Error)
    
    var errorDescription: String? {
      switch self {
      case .invalidResponse:
        return "La communication avec le serveur a échoué."
        
      case .badStatus(_, _):
        return "Une erreur inconnue est survenue."
        
      case .encoding, .decoding:
        return "Impossible de traiter les informations de l'utilisateur."
      }
    }
  }
}
