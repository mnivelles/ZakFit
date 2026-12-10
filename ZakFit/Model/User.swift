//
//  User.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 27/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import Foundation

struct User: Identifiable {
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
  
  var age: Int {
    Calendar.current.component(.year, from: Date.now) - Int(birthYear)
  }
}
