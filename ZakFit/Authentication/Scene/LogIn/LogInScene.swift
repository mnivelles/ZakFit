//
//  LogInScene.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 20/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import PopupView
import SwiftUI

struct LogInScene: View {
  @Environment(\.dismiss) private var dismiss
  
  private let isFullscreen: Bool?
  private let onOpenSignUp: () -> Void
  private let onAuthenticated: (AuthAPI.AuthResponse) -> Void
  
  init(isFullscreen: Bool? = nil,
       onOpenSignUp: @escaping () -> Void,
       onAuthenticated: @escaping (AuthAPI.AuthResponse) -> Void) {
    self.isFullscreen = isFullscreen
    self.onOpenSignUp = onOpenSignUp
    self.onAuthenticated = onAuthenticated
  }
  
  var body: some View {
    LogInSceneInternal(isFullscreen: isFullscreen,
                       close: { dismiss() },
                       onOpenSignUp: onOpenSignUp,
                       onAuthenticated: onAuthenticated)
  }
}

fileprivate struct LogInSceneInternal: View {
  @State private var vm: LogInViewModel
  
  @FocusState private var focusedField: Field?
  
  enum Field {
    case email
    case password
  }
  
  init(isFullscreen: Bool?,
       close: @escaping () -> Void,
       onOpenSignUp: @escaping () -> Void,
       onAuthenticated: @escaping (AuthAPI.AuthResponse) -> Void) {
    self._vm = State(initialValue: .init(isFullscreen: isFullscreen,
                                         close: close,
                                         onOpenSignUp: onOpenSignUp,
                                         onAuthenticated: onAuthenticated))
  }
  
  var body: some View {
    ZStack {
      formView
    }
    .scrollBounceBehavior(.basedOnSize)
    .navigationBarBackButtonHidden()
    .navigationTitle("Connexion_PLC")
    .toolbarTitleDisplayMode(.inline)
    .toolbar {
      ToolbarItem(placement: .cancellationAction) {
        Button("",
               systemImage: vm.topActionButtonIconName,
               action: vm.goBack)
        .disabled(vm.isLoading)
      }
    }
    .safeAreaInset(edge: .bottom) {
      footerView
    }
    .popup(item: $vm.errorMessage) { message in
      Toast.error(message)
        .padding(.horizontal)
    } customize: {
      $0
        .type(.floater())
        .position(.top)
        .autohideIn(4)
        .closeOnTapOutside(true)
    }
    .interactiveDismissDisabled(vm.isLoading)
  }
  
  private var formView: some View {
    Form {
      emailSection
      
      passwordSection
    }
    .disabled(vm.isLoading)
    .onSubmit {
      switch focusedField {
      case .email:
        focusedField = .password
      case .password:
        focusedField = nil
      case nil:
        break
      }
    }
  }
  
  private var emailSection: some View {
    Section {
      TextField("Courriel_PLC",
                text: $vm.email)
      .focused($focusedField, equals: .email)
      .autocorrectionDisabled(true)
      .textInputAutocapitalization(.never)
      .textContentType(.emailAddress)
      .keyboardType(.emailAddress)
      .submitLabel(.next)
    } footer: {
      if vm.emailErrorMessages.isNotEmpty {
        AuthFieldErrorMessages(vm.emailErrorMessages)
      }
    }
  }
  
  private var passwordSection: some View {
    Section {
      SecureField("Mot de passe_PLC",
                  text: $vm.password)
      .focused($focusedField, equals: .password)
      .autocorrectionDisabled(true)
      .textInputAutocapitalization(.never)
      .textContentType(.password)
      .submitLabel(.done)
    } footer: {
      if vm.passwordErrorMessages.isNotEmpty {
        AuthFieldErrorMessages(vm.passwordErrorMessages)
      }
    }
  }
  
  private var footerView: some View {
    VStack(spacing: Styles.actionsVerticalSpacing) {
      Button("Se connecter_PLC") {
        hideKeyboard()
        vm.actionButtonPerform()
      }
      .buttonStyle(.glassProminent)
      .buttonSizing(.flexible)
      .controlSize(.large)
      .disabled(vm.isActionButtonDisabled)
      
      AuthMessageWithAction(message: "Tu n’as pas de compte ?_PLC",
                            actionMessage: "Créer un compte_PLC",
                            action: vm.openSignUp)
    }
    .padding(.horizontal)
  }
}

fileprivate enum Styles {
  
  static let actionsVerticalSpacing = AppToken.Primitive.spacing3
}

#Preview {
  NavigationStack {
    LogInScene(isFullscreen: true,
               onOpenSignUp: {},
               onAuthenticated: { _ in })
  }
}
