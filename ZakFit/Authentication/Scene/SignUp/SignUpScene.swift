//
//  SignUpScene.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 20/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import PopupView
import SwiftUI

struct SignUpScene: View {
  @Environment(\.dismiss) private var dismiss
  
  private let isFullscreen: Bool?
  private let onOpenLogIn: () -> Void
  private let onAuthenticated: (AuthAPI.AuthResponse) -> Void
  
  init(isFullscreen: Bool? = nil,
       onOpenLogIn: @escaping () -> Void,
       onAuthenticated: @escaping (AuthAPI.AuthResponse) -> Void) {
    self.isFullscreen = isFullscreen
    self.onOpenLogIn = onOpenLogIn
    self.onAuthenticated = onAuthenticated
  }
  
  var body: some View {
    SignUpSceneInternal(isFullscreen: isFullscreen,
                        close: { dismiss() },
                        onOpenLogIn: onOpenLogIn,
                        onAuthenticated: onAuthenticated)
  }
}

fileprivate struct SignUpSceneInternal: View {
  @State private var vm: SignUpViewModel
  @State private var hasAppeared = false
  
  init(isFullscreen: Bool?,
       close: @escaping () -> Void,
       onOpenLogIn: @escaping () -> Void,
       onAuthenticated: @escaping (AuthAPI.AuthResponse) -> Void) {
    self._vm = State(initialValue: .init(isFullscreen: isFullscreen,
                                         close: close,
                                         onOpenLogIn: onOpenLogIn,
                                        onAuthenticated: onAuthenticated))
  }
  
  var body: some View {
    ZStack {
      formView
        .disabled(vm.isLoading)
        .id(vm.step)
        .transition(
          .asymmetric(
            insertion: .move(
              edge: vm
                .isMovingForward ? .trailing : .leading
            ),
            removal: .move(
              edge: vm
                .isMovingForward ? .leading : .trailing
            )
          )
        )
    }
    .background(Color(uiColor: .systemGroupedBackground).ignoresSafeArea())
    .scrollBounceBehavior(.basedOnSize)
    .navigationBarBackButtonHidden()
    .safeAreaBar(edge: .top) {
      headerView
    }
    .safeAreaBar(edge: .bottom) {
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
    .onAppear {
      hasAppeared = true
    }
  }
  
  private var headerView: some View {
    HStack(alignment: .center,
           spacing: Styles.headerSpacing) {
      GlassIconButton(icon: vm.topActionButtonIcon,
                      action: vm.topActionButtonPerform)
      .disabled(vm.isTopActionButtonDisabled)
      
      StepProgress(title: "Création de compte_PLC",
                   current: hasAppeared ? vm.currentStep : 0,
                   total: vm.totalStep)
    }
    .padding(.bottom, Styles.headerBottomPadding)
    .padding(.horizontal)
  }
  
  private var footerView: some View {
    VStack(spacing: Styles.actionsVerticalSpacing) {
      Button {
        hideKeyboard()
        vm.actionButtonPerform()
      } label: {
        HStack {
          if vm.isLoading {
            ProgressView()
          } else {
            Text(vm.actionButtonLabel)
              .fontWeight(.semibold)
          }
        }
      }
      .if(vm.isActionButtonProminent, then: {
        $0.buttonStyle(.glassProminent)
      }, else: {
        $0.buttonStyle(.glass)
      })
      .buttonSizing(.flexible)
      .controlSize(.large)
      .disabled(vm.isActionButtonDisabled)
      
      AuthMessageWithAction(message: "As-tu déjà un compte ?_PLC",
                            actionMessage: "Se connecter_PLC",
                            action: vm.openLogIn)
    }
    .padding(.top, Styles.actionsTopPadding)
    .padding(.horizontal)
  }
  
  @ViewBuilder
  private var formView: some View {
    switch vm.step {
    case .main:
      SignUpMainInfos(vm: $vm)
    case .additional:
      SignUpAdditionalInfos(vm: $vm)
    case .food:
      SignUpFoodInfos(vm: $vm)
    }
  }
}

fileprivate enum Styles {
  static let headerSpacing = AppToken.Primitive.spacing3
  static let headerBottomPadding = AppToken.Primitive.padding1
  
  static let actionsVerticalSpacing = AppToken.Primitive.spacing3
  static let actionsTopPadding = AppToken.Primitive.padding1
}

#Preview {
  NavigationStack {
    SignUpScene(isFullscreen: true,
                onOpenLogIn: {},
                onAuthenticated: { _ in })
  }
}
