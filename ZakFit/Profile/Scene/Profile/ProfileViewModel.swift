//
//  ProfileViewModel.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 27/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

@Observable
final class ProfileViewModel {
  
  private let store: UserStore
  
  private(set) var user: User?
  
  var isLoading: Bool
  var errorMessage: String?
  var successMessage: String?
  var infoMessage: String?
  private let userClient: UserAPI.Client
  
  var isSignUpPresented: Bool
  var isLogInPresented: Bool
  var selectedEditForm: EditForm?
  
  enum EditForm: Identifiable {
    case updateEmail(currentEmail: String)
    case updatePassword
    case updateProfile(user: User)
    
    var id: String {
      switch self {
      case .updateEmail(let currentEmail):
        "update_email_\(currentEmail)"
      case .updatePassword:
        "update_password"
      case .updateProfile(let user):
        "update_user_\(user.firstName)_\(user.lastName)"
      }
    }
  }
  
  init(store: UserStore) {
    self.store = store
    
    self.user = nil
    
    self.isLoading = false
    self.errorMessage = nil
    self.infoMessage = nil
    self.userClient = .init()
    
    self.isSignUpPresented = false
    self.isLogInPresented = false
    self.selectedEditForm = nil
  }
  
  var hasUser: Bool {
    user != nil
  }
  
  func fetchUser(withMessage: Bool = true) async {
    errorMessage = nil
    infoMessage = nil
    user = nil
    isLoading = true
    
    defer {
      isLoading = false
    }
    
    guard let token = store.token else {
      return
    }
    
    do {
      let response = try await userClient.fetchOne(token: token)
      user = response.toModel()
      
      if withMessage {
        infoMessage = "Ton profil a été chargé_PLC"
      }
    } catch {
      user = nil
      errorMessage = error.localizedDescription
    }
  }
  
  func logInUser(response: AuthAPI.AuthResponse) {
    store.addToken(response.token)
    
    successMessage = "Content de te revoir, \(response.user.firstName) !_PLC"
    
    Task {
      await fetchUser(withMessage: false)
    }
  }
  
  func logOutUser() {
    store.removeToken()
    
    user = nil
    infoMessage = "Tu es maintenant déconnecté_PLC"
  }
  
  func showSignUpUser() {
    isSignUpPresented = true
  }
  
  func showLogInUser() {
    isLogInPresented = true
  }
  
  func openEditEmail() {
    guard let currentEmail = user?.email else {
      return
    }
    
    selectedEditForm = .updateEmail(currentEmail: currentEmail)
  }
  
  func openEditPassword() {
    selectedEditForm = .updatePassword
  }
  
  func openEditProfile() {
    guard let user else {
      return
    }
    
    selectedEditForm = .updateProfile(user: user)
  }
}
