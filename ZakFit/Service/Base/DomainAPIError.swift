//
//  DomainAPIError.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 23/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import Foundation

protocol DomainAPIError: LocalizedError {
  static var invalidResponse: Self { get }
  static func badStatus(_ code: Int, _ reason: String) -> Self
  static func encoding(_ error: Error) -> Self
  static func decoding(_ error: Error) -> Self
}
