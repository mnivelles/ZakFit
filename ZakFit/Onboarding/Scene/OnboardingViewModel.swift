//
//  OnboardingViewModel.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 22/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

@Observable
final class OnboardingViewModel {
  
  var path: [Route]
  
  enum Route: Hashable {
    case signUp
    case logIn
  }
  
  init() {
    self.path = []
  }
  
  func openSignUp() {
    path = [.signUp]
  }
  
  func openLogIn() {
    path = [.logIn]
  }
}
