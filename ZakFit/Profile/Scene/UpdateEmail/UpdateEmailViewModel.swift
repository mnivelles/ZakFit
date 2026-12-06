//
//  UpdateEmailViewModel.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 06/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

@Observable
final class UpdateEmailViewModel {
  
  private(set) var currentEmail: String
  var newEmail: String
  var currentPassword: String
  
  var isLoading: Bool
  var warningMessage: String?
  
  private let close: () -> Void
  private let onSuccess: () -> Void
  
  private let userStore: UserStore
  
  private let userClient: UserAPI.Client
  
  init(currentEmail: String,
       userStore: UserStore,
       close: @escaping () -> Void,
       onSuccess: @escaping () -> Void) {
    self.currentEmail = currentEmail
    self.newEmail = ""
    self.currentPassword = ""
    
    self.isLoading = false
    self.warningMessage = nil
    
    self.close = close
    self.onSuccess = onSuccess
    
    self.userStore = userStore
    
    self.userClient = .init()
  }
  
  func closeForm() {
    close()
  }
  
  func updateEmail() {
    warningMessage = nil
    isLoading = true
    
    defer {
      isLoading = false
    }
    
    guard let token = userStore.token else {
      warningMessage = "Tu n'es pas connecté._PLC"
      return
    }
    
    let payload = UserAPI.UpdateUserEmailRequest(currentPassword: currentPassword,
                                                 newEmail: newEmail)
    
    Task {
      do {
        try await userClient.updateEmail(payload,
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
    isNewEmailValid && isCurrentPasswordValid
  }
  
  var newEmailErrorMessages: [String] {
    var messages: [String] = []
    
    if newEmail.isEmpty {
      messages.append("Le courriel est requis_PLC")
      return messages
    }
    
    if !Constraints.isEmail(newEmail) {
      messages.append("Le courriel n'est pas valide_PLC")
    }
    
    return messages
  }
  
  var currentPasswordErrorMessages: [String] {
    var messages: [String] = []
    
    if !isCurrentPasswordValid {
      messages.append("Le mot de passe est requis_PLC")
    }
    
    return messages
  }
  
  private var isNewEmailValid: Bool {
    Constraints.isEmail(newEmail)
  }
  
  private var isCurrentPasswordValid: Bool {
    currentPassword.isNotEmpty
  }
}
