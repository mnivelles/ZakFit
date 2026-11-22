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
  
  private let close: () -> Void
  private let onOpenSignUp: () -> Void
  private let isFullscreen: Bool
  
  init(isFullscreen: Bool?,
       close: @escaping () -> Void,
       onOpenSignUp: @escaping () -> Void) {
    self.email = ""
    self.password = ""
    
    self.close = close
    self.onOpenSignUp = onOpenSignUp
    self.isFullscreen = (isFullscreen == true)
  }
  
  func goBack() {
    close()
  }
  
  func openSignUp() {
    onOpenSignUp()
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
}
