//
//  SignUpScene.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 20/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

struct SignUpScene: View {
  @Environment(\.dismiss) private var dismiss
  
  private let isFullscreen: Bool?
  private let onOpenLogIn: () -> Void
  
  init(isFullscreen: Bool? = nil,
       onOpenLogIn: @escaping () -> Void) {
    self.isFullscreen = isFullscreen
    self.onOpenLogIn = onOpenLogIn
  }
  
  var body: some View {
    SignUpSceneInternal(isFullscreen: isFullscreen,
                        close: { dismiss() },
                        onOpenLogIn: onOpenLogIn)
  }
}

struct SignUpSceneInternal: View {
  @State private var vm: SignUpViewModel
  @State private var hasAppeared = false
  
  init(isFullscreen: Bool?,
       close: @escaping () -> Void,
       onOpenLogIn: @escaping () -> Void) {
    self._vm = State(initialValue: .init(isFullscreen: isFullscreen,
                                         close: close,
                                         onOpenLogIn: onOpenLogIn))
  }
  
  var body: some View {
    ZStack {
      formView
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
    .onAppear {
      hasAppeared = true
    }
  }
  
  private var headerView: some View {
    HStack(alignment: .center,
           spacing: Styles.headerSpacing) {
      GlassIconButton(icon: vm.topActionButtonIcon,
                      action: vm.topActionButtonPerform)
      
      StepProgress(title: "Création de compte_PLC",
                   current: hasAppeared ? vm.currentStep : 0,
                   total: vm.totalStep)
    }
    .padding(.bottom, Styles.hearderBottomPadding)
    .padding(.horizontal)
  }
  
  private var footerView: some View {
    VStack(spacing: Styles.actionsVerticalSpacing) {
      Button(vm.actionButtonLabel,
             action: vm.actionButtonPerform)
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
  static let hearderBottomPadding = AppToken.Primitive.padding1
  
  static let actionsVerticalSpacing = AppToken.Primitive.spacing3
  static let actionsTopPadding = AppToken.Primitive.padding1
}

#Preview {
  NavigationStack {
    SignUpScene(isFullscreen: true, onOpenLogIn: {})
  }
}
