//
//  UpdatePasswordScene.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 06/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import PopupView
import SwiftUI

struct UpdatePasswordScene: View {
  @Environment(UserStore.self) private var userStore
  @Environment(\.dismiss) private var dismiss
  
  private let onAuthenticated: (AuthAPI.AuthResponse) -> Void
  
  init(onAuthenticated: @escaping (AuthAPI.AuthResponse) -> Void) {
    self.onAuthenticated = onAuthenticated
  }
  
  var body: some View {
    UpdatePasswordSceneInternal(userStore: userStore,
                                close: { dismiss() },
                                onAuthenticated: onAuthenticated)
  }
}

struct UpdatePasswordSceneInternal: View {
  @State private var vm: UpdatePasswordViewModel
  
  @FocusState private var focusedField: Field?
  
  enum Field {
    case currentPassword
    case newPassword
    case confirmNewPassword
  }
  
  init(userStore: UserStore,
       close: @escaping () -> Void,
       onAuthenticated: @escaping (AuthAPI.AuthResponse) -> Void) {
    self._vm = State(initialValue: .init(userStore: userStore,
                                         close: close,
                                         onAuthenticated: onAuthenticated))
  }
  
  var body: some View {
    NavigationStack {
      VStack {
        Form {
          currentPasswordSection
          
          newPasswordSection
        }
      }
      .navigationTitle("Mise à jour du mot de passe_PLC")
      .toolbarTitleDisplayMode(.inline)
      .toolbar {
        ToolbarItem(placement: .cancellationAction) {
          Button(role: .cancel, action: vm.closeForm)
            .disabled(vm.isLoading)
        }
        
        ToolbarItem(placement: .confirmationAction) {
          Button(role: .confirm, action: vm.updatePassword)
            .disabled(vm.isConfirmationButtonDisabled)
        }
      }
    }
    .popup(item: $vm.warningMessage) { message in
      Toast.warning(message)
        .padding(.horizontal)
    } customize: {
      $0
        .type(.floater())
        .position(.top)
        .autohideIn(4)
        .closeOnTapOutside(true)
    }
  }
  
  private var currentPasswordSection: some View {
    Section {
      SecureField("Mot de passe_PLC",
                  text: $vm.currentPassword)
      .focused($focusedField, equals: .currentPassword)
      .autocorrectionDisabled(true)
      .textInputAutocapitalization(.never)
      .textContentType(.password)
      .submitLabel(.next)
    } header: {
      Text("Mot de passe actuel_PLC")
        .font(Styles.sectionHeaderFont)
    } footer: {
      if vm.currentPasswordErrorMessages.isNotEmpty {
        FormFieldErrorMessages(vm.currentPasswordErrorMessages)
      }
    }
    .headerProminence(.increased)
  }
  
  private var newPasswordSection: some View {
    Section {
      SecureField("Mot de passe_PLC",
                  text: $vm.newPassword)
      .focused($focusedField, equals: .newPassword)
      .autocorrectionDisabled(true)
      .textInputAutocapitalization(.never)
      .textContentType(.password)
      .submitLabel(.next)
      
      SecureField("Confirmer le mot de passe_PLC",
                  text: $vm.confirmNewPassword)
      .focused($focusedField, equals: .confirmNewPassword)
      .autocorrectionDisabled(true)
      .textInputAutocapitalization(.never)
      .textContentType(.password)
      .submitLabel(.done)
    } header: {
      Text("Nouveau mot de passe_PLC")
        .font(Styles.sectionHeaderFont)
    } footer: {
      passwordRulesView
    }
    .headerProminence(.increased)
  }
  
  private var passwordRulesView: some View {
    VStack(alignment: .leading,
           spacing: Styles.rulesSpacing) {
      FormPasswordValidationRuleView(label: "Une lettre majuscule_PLC",
                                 isValid: vm.hasUppercaseLetter)
      
      FormPasswordValidationRuleView(label: "Une lettre minuscule_PLC",
                                 isValid: vm.hasLowercaseLetter)
      
      FormPasswordValidationRuleView(label: "Un chiffre_PLC",
                                 isValid: vm.hasAtLeastOneNumber)
      
      FormPasswordValidationRuleView(label: "Au moins \(Constraints.User.Password.length.lowerBound) caractères_PLC",
                                 isValid: vm.hasAtLeastXcharacters)
      
      if vm.newPassword.count >= Constraints.User.Password.length.lowerBound {
        FormPasswordValidationRuleView(label: "Au maximum \(Constraints.User.Password.length.upperBound) caractères_PLC",
                                   isValid: vm.hasAtMostXcharacters)
      }
      
      FormPasswordValidationRuleView(label: "Les mots de passe sont identiques_PLC",
                                 isValid: vm.hasPasswordMatch)
    }
  }
}

fileprivate enum Styles {
  
  static let sectionHeaderFont: Font = .headline
  
  static let rulesSpacing = AppToken.Primitive.spacing3
}

#Preview {
  @Previewable @State var userStore = UserStore()
  
  UpdatePasswordScene(onAuthenticated: { _ in })
    .environment(userStore)
}
