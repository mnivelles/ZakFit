//
//  LogInViewModel.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 20/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

@Observable
final class LogInViewModel {
  var email: String
  var password: String
  
  var isLoading: Bool
  var errorMessage: String?
  
  private let isFullscreen: Bool
  private let close: () -> Void
  private let onOpenSignUp: () -> Void
  private let onAuthenticated: (AuthAPI.AuthResponse) -> Void
  
  private let authClient: AuthAPI.Client
  
  init(isFullscreen: Bool?,
       close: @escaping () -> Void,
       onOpenSignUp: @escaping () -> Void,
       onAuthenticated: @escaping (AuthAPI.AuthResponse) -> Void) {
    self.email = ""
    self.password = ""
    
    self.isLoading = false
    self.errorMessage = nil
    
    self.isFullscreen = (isFullscreen == true)
    self.close = close
    self.onOpenSignUp = onOpenSignUp
    self.onAuthenticated = onAuthenticated
    
    self.authClient = .init()
  }
  
  func goBack() {
    close()
  }
  
  func openSignUp() {
    onOpenSignUp()
  }
  
  var isActionButtonDisabled: Bool {
    if isLoading {
      return true
    }
    
    return !isValid
  }
  
  func actionButtonPerform() {
    Task {
      await logInUser(onSuccess: onAuthenticated)
    }
  }
  
  var topActionButtonIconName: String {
    if isFullscreen {
      AppImage.Icon.close.systemName
    } else {
      AppImage.Icon.back.systemName
    }
  }
  
  var emailErrorMessages: [String] {
    var messages: [String] = []
    
    if email.isEmpty {
      messages.append("Le courriel est requis_PLC")
      return messages
    }
    
    if !isEmailValid {
      messages.append("Le courriel n'est pas valide_PLC")
    }
    
    return messages
  }
  
  var passwordErrorMessages: [String] {
    var messages: [String] = []
    
    if !isPasswordValid {
      messages.append("Le mot de passe est requis_PLC")
    }
    
    return messages
  }
  
  var isValid: Bool {
    isEmailValid && isPasswordValid
  }
  
  private var isEmailValid: Bool {
    Constraints.isEmail(email)
  }
  
  private var isPasswordValid: Bool {
    password.isNotEmpty
  }
  
  private func logInUser(onSuccess: (AuthAPI.AuthResponse) -> Void) async {
    guard isValid else {
      return
    }
    
    isLoading = true
    errorMessage = nil
    
    defer {
      isLoading = false
    }
    
    let logInRequest: AuthAPI.LogInRequest = .init(
      email: email.trimmed,
      password: password
    )
    
    do {
      let response = try await authClient.logIn(logInRequest)
      
      print("Log in \(response.user.firstName) \(response.user.lastName)")
      
      onSuccess(response)
    } catch {
      errorMessage = error.localizedDescription
    }
  }
}
