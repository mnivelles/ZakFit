//
//  UserAPIDTO.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 23/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import Foundation

enum UserAPI {
  struct UserResponse: Decodable, Identifiable {
    let id: UUID
    let firstName: String
    let lastName: String
    let email: String
    let personGender: PersonGender
    let birthYear: UInt16
    let massInKilograms: UInt8
    let heightInCentimeters: UInt8
    let dietaryPreferences: Set<DietaryPreference>
    let allergens: Set<Allergen>
  }
}
