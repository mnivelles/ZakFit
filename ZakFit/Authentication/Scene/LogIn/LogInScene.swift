//
//  LogInScene.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 20/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

struct LogInScene: View {
  @Environment(\.dismiss) private var dismiss
  
  private let onOpenSignUp: () -> Void
  private let isFullscreen: Bool?
  
  init(isFullscreen: Bool? = nil,
       onOpenSignUp: @escaping () -> Void) {
    self.isFullscreen = isFullscreen
    self.onOpenSignUp = onOpenSignUp
  }
  
  var body: some View {
    LogInSceneInternal(isFullscreen: isFullscreen,
                       close: { dismiss() },
                       onOpenSignUp: onOpenSignUp)
  }
}

struct LogInSceneInternal: View {
  @State private var vm: LogInViewModel
  
  @FocusState private var focusedField: Field?
  
  enum Field {
    case email
    case password
  }
  
  init(isFullscreen: Bool?,
       close: @escaping () -> Void,
       onOpenSignUp: @escaping () -> Void) {
    self._vm = State(initialValue: .init(isFullscreen: isFullscreen,
                                         close: close,
                                         onOpenSignUp: onOpenSignUp))
  }
  
  var body: some View {
    Form {
      emailSection
      
      passwordSection
    }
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
    .scrollBounceBehavior(.basedOnSize)
    .navigationBarBackButtonHidden()
    .navigationTitle("Connexion_PLC")
    .toolbarTitleDisplayMode(.inline)
    .toolbar {
      ToolbarItem(placement: .cancellationAction) {
        Button("",
               systemImage: vm.topActionButtonIconName,
               action: vm.goBack)
      }
    }
    .safeAreaInset(edge: .bottom) {
      VStack(spacing: Styles.actionsVerticalSpacing) {
        Button("Se connecter_PLC",
               action: {})
        .buttonStyle(.glassProminent)
        .buttonSizing(.flexible)
        .controlSize(.large)
        
        AuthMessageWithAction(message: "Tu n’as pas de compte ?_PLC",
                              actionMessage: "Créer un compte_PLC",
                              action: vm.openSignUp)
      }
      .padding(.horizontal)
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
}

fileprivate enum Styles {
  
  static let actionsVerticalSpacing = AppToken.Primitive.spacing3
}

#Preview {
  NavigationStack {
    LogInScene(isFullscreen: true,
               onOpenSignUp: {})
  }
}
