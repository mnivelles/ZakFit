//
//  UpdateProfileViewModel.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 06/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

@Observable
final class UpdateProfileViewModel {
  
  var firstName: String
  var lastName: String
  var personGender: PersonGender
  var birthYear: UInt16
  var massInKilograms: UInt8
  var heightInCentimeters: UInt8
  var healthGoal: HealthGoal
  var dietaryPreferences: Set<DietaryPreference>
  var allergens: Set<Allergen>
  
  var isLoading: Bool
  var warningMessage: String?
  
  private let close: () -> Void
  private let onSuccess: () -> Void
  
  private let userStore: UserStore
  
  private let userClient: UserAPI.Client
  
  init(user: User,
       userStore: UserStore,
       close: @escaping () -> Void,
       onSuccess: @escaping () -> Void) {
    self.firstName = ""
    self.lastName = ""
    self.personGender = .other
    self.birthYear = 2001
    self.massInKilograms = 70
    self.heightInCentimeters = 175
    self.healthGoal = .massLoss
    self.dietaryPreferences = []
    self.allergens = []
    
    self.isLoading = false
    self.warningMessage = nil
    
    self.close = close
    self.onSuccess = onSuccess
    
    self.userStore = userStore
    
    self.userClient = .init()
    
    self.setUserData(user: user)
  }
  
  func closeForm() {
    close()
  }
  
  func updateProfile() {
    warningMessage = nil
    isLoading = true
    
    defer {
      isLoading = false
    }
    
    guard let token = userStore.token else {
      warningMessage = "Tu n'es pas connecté._PLC"
      return
    }
    
    let payload = UserAPI.UpdateUserProfileRequest(
      firstName: firstName,
      lastName: lastName,
      personGender: personGender,
      birthYear: birthYear,
      massInKilograms: massInKilograms,
      heightInCentimeters: heightInCentimeters,
      healthGoal: healthGoal,
      dietaryPreferences: dietaryPreferences,
      allergens: allergens
    )
    
    Task {
      do {
        try await userClient.updateProfile(payload,
                                           token: token)
        
        onSuccess()
      } catch {
        warningMessage = error.localizedDescription
      }
    }
  }
  
  var isConfirmationButtonDisabled: Bool {
    !isValid || isLoading
  }
  
  var isValid: Bool {
    isFirstNameValid && isLastNameValid
  }
  
  var firstNameErrorMessages: [String] {
    let trimmed = firstName.trimmed
    
    if trimmed.isEmpty {
      return ["Le prénom est requis_PLC"]
    }
    
    if !Constraints.User.FirstName.length.contains(trimmed.count) {
      let min = Constraints.User.FirstName.length.lowerBound
      let max = Constraints.User.FirstName.length.upperBound
      return ["Le prénom doit faire entre \(min) et \(max) caractères_PLC"]
    }
    
    return []
  }
  
  var lastNameErrorMessages: [String] {
    let trimmed = lastName.trimmed
    
    if trimmed.isEmpty {
      return ["Le nom est requis_PLC"]
    }
    
    if !Constraints.User.LastName.length.contains(trimmed.count) {
      let min = Constraints.User.LastName.length.lowerBound
      let max = Constraints.User.LastName.length.upperBound
      return ["Le nom doit faire entre \(min) et \(max) caractères_PLC"]
    }
    
    return []
  }
  
  private var isFirstNameValid: Bool {
    let trimmed = firstName.trimmed
    
    return Constraints.User.FirstName.length.contains(trimmed.count)
  }
  
  private var isLastNameValid: Bool {
    let trimmed = lastName.trimmed
    
    return Constraints.User.LastName.length.contains(trimmed.count)
  }
  
  private func setUserData(user: User) {
    firstName = user.firstName
    lastName = user.lastName
    personGender = user.personGender
    birthYear = user.birthYear
    massInKilograms = user.massInKilograms
    heightInCentimeters = user.heightInCentimeters
    healthGoal = user.healthGoal
    dietaryPreferences = user.dietaryPreferences
    allergens = user.allergens
  }
}
