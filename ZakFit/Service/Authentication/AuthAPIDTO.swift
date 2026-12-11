//
//  AuthAPIDTO.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 23/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//

import Foundation

extension AuthAPI {
  struct RegisterRequest: Encodable {
    let firstName: String
    let lastName: String
    let email: String
    let password: String
    let personGender: PersonGender
    let birthYear: UInt16
    let massInKilograms: UInt8
    let heightInCentimeters: UInt8
    let healthGoal: HealthGoal
    let dietaryPreferences: Set<DietaryPreference>
    let allergens: Set<Allergen>
  }
  
  struct LogInRequest: Encodable {
    let email: String
    let password: String
  }
  
  struct AuthResponse: Decodable {
    let token: String
    let user: UserAPI.UserResponse
  }
}
