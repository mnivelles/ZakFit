//
//  UpdateEmailScene.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 06/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//

import PopupView
import SwiftUI

struct UpdateEmailScene: View {
  @Environment(UserStore.self) private var userStore
  @Environment(\.dismiss) private var dismiss
  
  private let currentEmail: String
  private let onSuccess: () -> Void
  
  init(currentEmail: String,
       onSuccess: @escaping () -> Void) {
    self.currentEmail = currentEmail
    self.onSuccess = onSuccess
  }
  
  var body: some View {
    UpdateEmailSceneInternal(currentEmail: currentEmail,
                             userStore: userStore,
                             close: { dismiss() },
                             onSuccess: onSuccess)
  }
}

struct UpdateEmailSceneInternal: View {
  @State private var vm: UpdateEmailViewModel
  
  @FocusState private var focusedField: Field?
  
  enum Field {
    case email
    case password
  }
  
  init(currentEmail: String,
       userStore: UserStore,
       close: @escaping () -> Void,
       onSuccess: @escaping () -> Void) {
    self._vm = State(initialValue: .init(currentEmail: currentEmail,
                                         userStore: userStore,
                                         close: close,
                                         onSuccess: onSuccess))
  }
  
  var body: some View {
    NavigationStack {
      VStack {
        Form {
          currentEmailSection
          
          newEmailSection
          
          passwordSection
        }
        .disabled(vm.isLoading)
      }
      .navigationTitle("Mise à jour du courriel_PLC")
      .toolbarTitleDisplayMode(.inline)
      .toolbar {
        ToolbarItem(placement: .cancellationAction) {
          Button(role: .cancel, action: vm.closeForm)
            .disabled(vm.isLoading)
        }
        
        ToolbarItem(placement: .confirmationAction) {
          Button(role: .confirm, action: vm.updateEmail)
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
  
  private var currentEmailSection: some View {
    Section {
      Text(vm.currentEmail)
    } header: {
      Text("Courriel actuel_PLC")
        .font(Styles.sectionHeaderFont)
    }
    .headerProminence(.increased)
  }
  
  private var newEmailSection: some View {
    Section {
      TextField("Courriel_PLC",
                text: $vm.newEmail)
      .focused($focusedField, equals: .email)
      .autocorrectionDisabled(true)
      .textInputAutocapitalization(.never)
      .textContentType(.emailAddress)
      .keyboardType(.emailAddress)
      .submitLabel(.next)
    } header: {
      Text("Nouveau courriel_PLC")
        .font(Styles.sectionHeaderFont)
    } footer: {
      if vm.newEmailErrorMessages.isNotEmpty {
        FormFieldErrorMessages(vm.newEmailErrorMessages)
      }
    }
    .headerProminence(.increased)
  }
  
  private var passwordSection: some View {
    Section {
      SecureField("Mot de passe_PLC",
                  text: $vm.currentPassword)
      .focused($focusedField, equals: .password)
      .autocorrectionDisabled(true)
      .textInputAutocapitalization(.never)
      .textContentType(.password)
      .submitLabel(.done)
    } header: {
      Text("Mot de passe pour confirmation_PLC")
        .font(Styles.sectionHeaderFont)
    } footer: {
      if vm.currentPasswordErrorMessages.isNotEmpty {
        FormFieldErrorMessages(vm.currentPasswordErrorMessages)
      }
    }
    .headerProminence(.increased)
  }
}

fileprivate enum Styles {
  
  static let sectionHeaderFont: Font = .headline
}

#Preview {
  @Previewable @State var userStore = UserStore()
  
  UpdateEmailScene(currentEmail: "camille@durand.fr",
                   onSuccess: {})
    .environment(userStore)
}
