//
//  SignUpMainInfos.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 20/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

struct SignUpMainInfos: View {
  @Binding var vm: SignUpViewModel
  
  @FocusState private var focusedField: Field?
  
  enum Field {
    case firstName
    case lastName
    case email
    case password
    case confirmPassword
  }
  
  var body: some View {
    Form {
      firstNameSection
      
      lastNameSection
      
      emailSection
      
      passwordSection
    }
    .onSubmit {
      switch focusedField {
      case .firstName:
        focusedField = .lastName
      case .lastName:
        focusedField = .email
      case .email:
        focusedField = .password
      case .password:
        focusedField = .confirmPassword
      case .confirmPassword:
        focusedField = nil
      case nil:
        break
      }
    }
  }
  
  private var firstNameSection: some View {
    Section {
      TextField("Prénom",
                text: $vm.firstName)
      .focused($focusedField, equals: .firstName)
      .autocorrectionDisabled(true)
      .textInputAutocapitalization(.words)
      .textContentType(.name)
      .submitLabel(.next)
    } footer: {
      FormFieldErrorMessages(vm.firstNameErrorMessages)
    }
  }
  
  private var lastNameSection: some View {
    Section {
      TextField("Nom",
                text: $vm.lastName)
      .focused($focusedField, equals: .lastName)
      .autocorrectionDisabled(true)
      .textInputAutocapitalization(.words)
      .textContentType(.familyName)
      .submitLabel(.next)
    } footer: {
      FormFieldErrorMessages(vm.lastNameErrorMessages)
    }
  }
  
  private var emailSection: some View {
    Section {
      TextField("Courriel",
                text: $vm.email)
      .focused($focusedField, equals: .email)
      .autocorrectionDisabled(true)
      .textInputAutocapitalization(.never)
      .textContentType(.emailAddress)
      .keyboardType(.emailAddress)
      .submitLabel(.next)
    } footer: {
      FormFieldErrorMessages(vm.emailErrorMessages)
    }
  }
  
  private var passwordSection: some View {
    Section {
      SecureField("Mot de passe",
                  text: $vm.password)
      .focused($focusedField, equals: .password)
      .autocorrectionDisabled(true)
      .textInputAutocapitalization(.never)
      .textContentType(.password)
      .submitLabel(.next)
      
      SecureField("Confirmer le mot de passe",
                  text: $vm.confirmPassword)
      .focused($focusedField, equals: .confirmPassword)
      .autocorrectionDisabled(true)
      .textInputAutocapitalization(.never)
      .textContentType(.password)
      .submitLabel(.done)
    } footer: {
      passwordRulesView
    }
  }
  
  private var passwordRulesView: some View {
    VStack(alignment: .leading,
           spacing: Styles.rulesSpacing) {
      FormPasswordValidationRuleView(label: "Une lettre majuscule",
                                 isValid: vm.hasUppercaseLetter)
      
      FormPasswordValidationRuleView(label: "Une lettre minuscule",
                                 isValid: vm.hasLowercaseLetter)
      
      FormPasswordValidationRuleView(label: "Un chiffre",
                                 isValid: vm.hasAtLeastOneNumber)
      
      FormPasswordValidationRuleView(label: "Au moins \(Constraints.User.Password.length.lowerBound) caractères",
                                 isValid: vm.hasAtLeastXcharacters)
      
      if vm.password.count >= Constraints.User.Password.length.lowerBound {
        FormPasswordValidationRuleView(label: "Au maximum \(Constraints.User.Password.length.upperBound) caractères",
                                   isValid: vm.hasAtMostXcharacters)
      }
      
      FormPasswordValidationRuleView(label: "Les mots de passe sont identiques",
                                 isValid: vm.hasPasswordMatch)
    }
  }
}

fileprivate enum Styles {
  static let rulesSpacing = AppToken.Primitive.spacing3
}

#Preview {
  @Previewable @State var vm: SignUpViewModel = .init(isFullscreen: false,
                                                      close: {},
                                                      onOpenLogIn: {},
                                                      onAuthenticated: { _ in })
  
  SignUpMainInfos(vm: $vm)
}
