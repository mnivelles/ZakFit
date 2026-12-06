//
//  UpdatePasswordViewModel.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 06/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

@Observable
final class UpdatePasswordViewModel {

  var currentPassword: String
  var newPassword: String
  var confirmNewPassword: String
  
  var isLoading: Bool
  var warningMessage: String?
  
  private let close: () -> Void
  private let onAuthenticated: (AuthAPI.AuthResponse) -> Void
  
  private let userStore: UserStore
  
  private let userClient: UserAPI.Client
  
  init(userStore: UserStore,
       close: @escaping () -> Void,
       onAuthenticated: @escaping (AuthAPI.AuthResponse) -> Void) {
    self.currentPassword = ""
    self.newPassword = ""
    self.confirmNewPassword = ""
    
    self.isLoading = false
    self.warningMessage = nil
    
    self.close = close
    self.onAuthenticated = onAuthenticated
    
    self.userStore = userStore
    
    self.userClient = .init()
  }
  
  func closeForm() {
    close()
  }
  
  func updatePassword() {
    warningMessage = nil
    isLoading = true
    
    defer {
      isLoading = false
    }
    
    guard let token = userStore.token else {
      warningMessage = "Tu n'es pas connecté._PLC"
      return
    }
    
    let payload = UserAPI.UpdateUserPasswordRequest(currentPassword: currentPassword,
                                                    newPassword: newPassword)
    
    Task {
      do {
        let response = try await userClient.updatePassword(payload,
                                                           token: token)
        
        onAuthenticated(response)
      } catch {
        warningMessage = error.localizedDescription
      }
    }
  }
  
  var isConfirmationButtonDisabled: Bool {
    !isValid || isLoading
  }
  
  var isValid: Bool {
    isCurrentPasswordValid && isNewPasswordValid
  }
  
  var currentPasswordErrorMessages: [String] {
    var messages: [String] = []
    
    if !isCurrentPasswordValid {
      messages.append("Le mot de passe est requis_PLC")
    }
    
    return messages
  }
  
  var hasUppercaseLetter: Bool {
    Constraints.hasUppercaseLetter(newPassword)
  }
  
  var hasLowercaseLetter: Bool {
    Constraints.hasLowercaseLetter(newPassword)
  }
  
  var hasAtLeastOneNumber: Bool {
    Constraints.hasAtLeastOneNumber(newPassword)
  }
  
  var hasAtLeastXcharacters: Bool {
    Constraints.hasAtLeastXcharacters(newPassword,
                                      minLength: Constraints.User.Password.length.lowerBound)
  }
  
  var hasAtMostXcharacters: Bool {
    Constraints.hasAtMostXcharacters(newPassword,
                                     maxLength: Constraints.User.Password.length.upperBound)
  }
  
  var hasPasswordMatch: Bool {
    newPassword.isNotEmpty && newPassword == confirmNewPassword
  }
  
  private var isCurrentPasswordValid: Bool {
    currentPassword.isNotEmpty
  }
  
  private var isNewPasswordValid: Bool {
    hasUppercaseLetter
    && hasLowercaseLetter
    && hasAtLeastOneNumber
    && hasAtLeastXcharacters
    && hasAtMostXcharacters
    && hasPasswordMatch
  }
}
