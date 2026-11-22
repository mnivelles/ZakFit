//
//  SignUpViewModel.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 20/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

@Observable
final class SignUpViewModel {
  
  // Step
  var step: Step
  private(set) var isMovingForward: Bool = true
  
  // Main
  var firstName: String
  var lastName: String
  var email: String
  var password: String
  var confirmPassword: String
  
  // Additional
  var gender: PersonGender
  var birthYear: Int
  var mass: Int
  var height: Int
  
  // Food
  var dietaryPreferences: Set<DietaryPreference>
  var allergens: Set<Allergen>
  
  //
  private var close: () -> Void
  private let onOpenLogIn: () -> Void
  private let isFullscreen: Bool
  
  enum Step: CaseIterable {
    case main
    case additional
    case food
    
    var current: UInt8 {
      switch self {
      case .main:
        1
      case .additional:
        2
      case .food:
        3
      }
    }
    
    var total: UInt8 {
      UInt8(Step.allCases.count)
    }
     
    var previous: Step? {
      switch self {
      case .main:
        nil
      case .additional:
          .main
      case .food:
          .additional
      }
    }
    
    var next: Step? {
      switch self {
      case .main:
          .additional
      case .additional:
          .food
      case .food:
        nil
      }
    }
    
    var isFirst: Bool {
      self == .main
    }
    
    var isLast: Bool {
      self == .food
    }
  }
  
  init(isFullscreen: Bool?,
       close: @escaping () -> Void,
       onOpenLogIn: @escaping () -> Void) {
    // Step
    self.step = .main
    
    // Main
    self.firstName = ""
    self.lastName = ""
    self.email = ""
    self.password = ""
    self.confirmPassword = ""
    
    // Additional
    self.gender = .other
    self.birthYear = 2001
    self.mass = 70
    self.height = 175
    
    // Food
    self.dietaryPreferences = []
    self.allergens = []
    
    //
    self.close = close
    self.onOpenLogIn = onOpenLogIn
    self.isFullscreen = (isFullscreen == true)
  }
  
  //
  
  func openLogIn() {
    onOpenLogIn()
  }
  
  // Step
  
  var currentStep: UInt8 {
    step.current
  }
  
  var totalStep: UInt8 {
    step.total
  }
  
  var isActionButtonProminent: Bool {
    step.isLast
  }
  
  var actionButtonLabel: String {
    if step.isLast {
      "Créer_PLC"
    } else {
      "Continuer_PLC"
    }
  }
  
  var isActionButtonDisabled: Bool {
    switch step {
    case .main:
      !isMainFormValid
    case .additional:
      false
    case .food:
      false
    }
  }
  
  func actionButtonPerform() {
    if step.isLast {
      return
    } else {
      goToNext()
    }
  }
  
  var topActionButtonIcon: Image {
    if step.isFirst && isFullscreen {
      AppImage.Icon.close.image
    } else if step.isFirst {
      AppImage.Icon.back.image
    } else {
      AppImage.Icon.formBack.image
    }
  }
  
  func topActionButtonPerform() {
    if step.isFirst {
      close()
    } else {
      goToPrevious()
    }
  }
  
  // Form
  
  var firstNameErrorMessages: [String] {
    var messages: [String] = []
    
    if firstName.trimmed.isEmpty {
      messages.append("Le prénom est requis_PLC")
      return messages
    }
    
    if !Constraints.User.FirstName.length.contains(firstName.count) {
      let min = Constraints.User.FirstName.length.lowerBound
      let max = Constraints.User.FirstName.length.upperBound
      messages.append("Le prénom doit faire entre \(min) et \(max) caractères_PLC")
    }
    
    return messages
  }
  
  var lastNameErrorMessages: [String] {
    var messages: [String] = []
    
    if lastName.trimmed.isEmpty {
      messages.append("Le nom est requis_PLC")
      return messages
    }
    
    if !Constraints.User.LastName.length.contains(lastName.count) {
      let min = Constraints.User.LastName.length.lowerBound
      let max = Constraints.User.LastName.length.upperBound
      messages.append("Le nom doit faire entre \(min) et \(max) caractères_PLC")
    }
    
    return messages
  }
  
  var emailErrorMessages: [String] {
    var messages: [String] = []
    
    if email.isEmpty {
      messages.append("Le courriel est requis_PLC")
      return messages
    }
    
    if !Constraints.isEmail(email) {
      messages.append("Le courriel n'est pas valide_PLC")
    }
    
    return messages
  }
  
  var hasUppercaseLetter: Bool {
    Constraints.hasUppercaseLetter(password)
  }
  
  var hasLowercaseLetter: Bool {
    Constraints.hasLowercaseLetter(password)
  }
  
  var hasAtLeastOneNumber: Bool {
    Constraints.hasAtLeastOneNumber(password)
  }
  
  var hasAtLeastXcharacters: Bool {
    Constraints.hasAtLeastXcharacters(password,
                                      minLength: Constraints.User.Password.length.lowerBound)
  }
  
  var hasAtMostXcharacters: Bool {
    Constraints.hasAtMostXcharacters(password,
                                     maxLength: Constraints.User.Password.length.upperBound)
  }
  
  var hasPasswordMatch: Bool {
    password.isNotEmpty && password == confirmPassword
  }
  
  // Private
  
  private var isMainFormValid: Bool {
    isFirstNameValid && isLastNameValid && isEmailValid && isPasswordValid
  }
  
  private var isFirstNameValid: Bool {
    var trimmed = firstName.trimmed
    
    return Constraints.User.FirstName.length.contains(trimmed.count)
  }
  
  private var isLastNameValid: Bool {
    var trimmed = lastName.trimmed
    
    return Constraints.User.LastName.length.contains(trimmed.count)
  }
  
  private var isEmailValid: Bool {
    Constraints.isEmail(email)
  }
  
  private var isPasswordValid: Bool {
    hasUppercaseLetter
    && hasLowercaseLetter
    && hasAtLeastOneNumber
    && hasAtLeastXcharacters
    && hasAtMostXcharacters
    && hasPasswordMatch
  }
  
  private func goToPrevious() {
    guard let previous = step.previous else {
      return
    }
    
    isMovingForward = false
    advance(to: previous)
  }
  
  private func goToNext() {
    guard let next = step.next else {
      return
    }
    
    isMovingForward = true
    advance(to: next)
  }
  
  private func advance(to newStep: Step) {
    Task { @MainActor in
      // permet de corriger un bug de transition des pages
      // lors du changement de sens.
      // Ex : vers la droite puis vers la gauche
      await Task.yield()
      withAnimation(.smooth) {
        step = newStep
      }
    }
  }
}
