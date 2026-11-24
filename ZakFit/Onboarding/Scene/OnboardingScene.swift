//
//  OnboardingScene.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 22/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

struct OnboardingScene: View {
  @State private var vm: OnboardingViewModel = .init()
  
  var body: some View {
    NavigationStack(path: $vm.path) {
      VStack {
        Spacer()
        
        Text("ZakFit")
          .font(Styles.titleFont)
        
        Spacer()
      }
      .safeAreaInset(edge: .bottom) {
        VStack(spacing: Styles.actionsSpacing) {
          Button("Créer un compte_PLC", action: vm.openSignUp)
            .buttonStyle(.glassProminent)
          
          Button("Se connecter_PLC", action: vm.openLogIn)
            .buttonStyle(.glass)
        }
        .buttonSizing(.flexible)
        .controlSize(.large)
        .padding(.horizontal)
      }
      .navigationDestination(for: OnboardingViewModel.Route.self) { route in
        switch route {
        case .signUp:
          SignUpScene(onOpenLogIn: vm.openLogIn, onAuthenticated: { _ in })
        case .logIn:
          LogInScene(onOpenSignUp: vm.openSignUp, onAuthenticated: { _ in })
        }
      }
    }
  }
}

fileprivate enum Styles {
  static let titleFont: Font = .system(size: 48,
                                       weight: .bold)
    .width(.expanded)
  
  static let actionsSpacing = AppToken.Primitive.spacing3
}

#Preview {
  OnboardingScene()
}
