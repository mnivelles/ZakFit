//
//  UserAPIDTO.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 23/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import Foundation

extension UserAPI {
  struct UserResponse: Decodable, Identifiable {
    let id: UUID
    let firstName: String
    let lastName: String
    let email: String
    let personGender: PersonGender
    let birthYear: UInt16
    let massInKilograms: UInt8
    let heightInCentimeters: UInt8
    let healthGoal: HealthGoal
    let dietaryPreferences: Set<DietaryPreference>
    let allergens: Set<Allergen>
  }
  
  struct UpdateUserEmailRequest: Encodable {
    let currentPassword: String
    let newEmail: String
  }
  
  struct UpdateUserPasswordRequest: Encodable {
    let currentPassword: String
    let newPassword: String
  }
  
  struct UpdateUserProfileRequest: Encodable {
    let firstName: String
    let lastName: String
    let personGender: PersonGender
    let birthYear: UInt16
    let massInKilograms: UInt8
    let heightInCentimeters: UInt8
    let healthGoal: HealthGoal
    let dietaryPreferences: Set<DietaryPreference>
    let allergens: Set<Allergen>
  }
}

extension UserAPI.UserResponse {
  func toModel() -> User {
    User(
      id: id,
      firstName: firstName,
      lastName: lastName,
      email: email,
      personGender: personGender,
      birthYear: birthYear,
      massInKilograms: massInKilograms,
      heightInCentimeters: heightInCentimeters,
      healthGoal: healthGoal,
      dietaryPreferences: dietaryPreferences,
      allergens: allergens
    )
  }
}
