//
//  ProfileScene.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 27/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import PopupView
import SwiftUI

struct ProfileScene: View {
  @Environment(UserStore.self) private var userStore
  
  var body: some View {
    ProfileSceneInternal(store: userStore)
  }
}

fileprivate struct ProfileSceneInternal: View {
  @State private var vm: ProfileViewModel
  
  init(store: UserStore) {
    self._vm = State(initialValue: .init(store: store))
  }
  
  var body: some View {
    NavigationStack {
      VStack {
        if vm.isLoading {
          ProgressView()
            .progressViewStyle(.circular)
            .controlSize(.extraLarge)
        } else if let user = vm.user {
          UserProfileView(user: user,
                          logUserOut: vm.logOutUser)
            .background(Styles.background)
        } else {
          emptyView
        }
      }
      .navigationTitle("Profil")
      .toolbar {
        if true || !vm.isLoading && vm.hasUser {
          ToolbarItem(placement: .primaryAction) {
            editUserButton
          }
        }
      }
    }
    .fullScreenCover(item: $vm.selectedEditForm) { form in
      switch form {
      case .updateEmail(let currentEmail):
        UpdateEmailScene(currentEmail: currentEmail) {
          Task {
            vm.selectedEditForm = nil
            
            await vm.fetchUser(withMessage: false)
          }
        }
      case .updatePassword:
        UpdatePasswordScene { response in
          vm.selectedEditForm = nil
          
          vm.logInUser(response: response)
        }
      case .updateProfile(let user):
        UpdateProfileScene(user: user) {
          Task {
            vm.selectedEditForm = nil
            
            await vm.fetchUser(withMessage: false)
          }
        }
      }
    }
    .fullScreenCover(isPresented: $vm.isSignUpPresented) {
      SignUpScene(isFullscreen: true,
                  onOpenLogIn: {
        vm.isSignUpPresented = false
        Task {
          try? await Task.sleep(for: .seconds(1))
          vm.showLogInUser()
        }
      },
                  onAuthenticated: { response in
        vm.isSignUpPresented = false
        
        vm.logInUser(response: response)
      })
    }
    .fullScreenCover(isPresented: $vm.isLogInPresented) {
      NavigationStack {
        LogInScene(isFullscreen: true,
                   onOpenSignUp: {
          vm.isLogInPresented = false
          Task {
            try? await Task.sleep(for: .seconds(1))
            vm.showSignUpUser()
          }
        },
                   onAuthenticated: { response in
          vm.isLogInPresented = false
          
          vm.logInUser(response: response)
        })
      }
    }
    .popup(item: $vm.infoMessage) { message in
      Toast.info(message)
        .padding(.horizontal)
    } customize: {
      $0
        .type(.floater())
        .position(.top)
        .autohideIn(3.2)
        .closeOnTapOutside(true)
    }
    .popup(item: $vm.successMessage) { message in
      Toast.success(message)
        .padding(.horizontal)
    } customize: {
      $0
        .type(.floater())
        .position(.top)
        .autohideIn(3.2)
        .closeOnTapOutside(true)
    }
    .popup(item: $vm.errorMessage) { message in
      Toast.error(message)
        .padding(.horizontal)
    } customize: {
      $0
        .type(.floater())
        .position(.top)
        .autohideIn(3.2)
        .closeOnTapOutside(true)
    }
    .task {
      await vm.fetchUser()
    }
  }
  
  private var emptyView: some View {
    VStack(alignment: .center,
           spacing: .zero) {
      ContentUnavailableView("Non connecté",
                             systemImage: AppImage.Icon.notLoggedIn.systemName,
                             description: Text("Connecte-toi pour retrouver ton historique d’activités, tes repas, tes objectifs et tes paramètres."))
      
      VStack(alignment: .center,
             spacing: Styles.actionsSpacing) {
        Button("Créer un compte", action: vm.showSignUpUser)
          .buttonStyle(.glassProminent)
        
        Button("Se connecter", action: vm.showLogInUser)
          .buttonStyle(.glass)
      }
      .buttonSizing(.flexible)
      .controlSize(.large)
      .padding(.horizontal)
      .padding(.bottom, Styles.actionsBottomPadding)
    }
  }
  
  private var editUserButton: some View {
    Menu("",
         systemImage: AppImage.Icon.editProfile.systemName) {
      Button("Modifier le courriel",
             systemImage: AppImage.Icon.editEmail.systemName,
             action: vm.openEditEmail)
      
      Button("Modifier le mot de passe",
             systemImage: AppImage.Icon.editPassword.systemName,
             action: vm.openEditPassword)
      
      Button("Modifier le profil",
             systemImage: AppImage.Icon.editUserProfile.systemName,
             action: vm.openEditProfile)
    }
  }
}

fileprivate struct UserProfileView: View {
  let user: User
  let logUserOut: () -> Void
  
  var body: some View {
    ScrollView {
      VStack(alignment: .center,
             spacing: 24) {
        ProfileHeader(firstName: user.firstName,
                      lastName: user.lastName,
                      email: user.email)
        
        ProfileSection(title: "Informations personnelles") {
          ProfileLabelValueSection(items: [
            .init(label: "Genre",
                  value: user.personGender.name),
            .init(label: "Année de naissance",
                  value: "\(user.birthYear)")
          ])
        }
        
        ProfileSection(title: "Mesures physiques") {
          ProfileLabelValueSection(items: [
            .init(label: "Masse",
                  value: massString),
            .init(label: "Taille",
                  value: heightString)
          ])
        }
        
        ProfileLabelValueSection(items: [
          .init(label: "Objectif de santé",
                value: user.healthGoal.name)
        ])
        
        ProfileSection(title: "Préférences alimentaires") {
          ProfileChipSection(items: dietaryPreferencesList)
        }
        
        ProfileSection(title: "Allergènes") {
          ProfileChipSection(items: allergensList)
        }
        
        Button("Se déconnecter",
               role: .destructive,
               action: logUserOut)
        .buttonStyle(.glass)
        .controlSize(.large)
        .buttonSizing(.flexible)
        .tint(.red)
      }
             .padding(.horizontal)
             .padding(.bottom)
    }
  }
  
  private var massString: String {
    let measurement = Measurement(value: Double(user.massInKilograms),
                                  unit: UnitMass.kilograms)
    return measurement.formatted(.measurement(width: .abbreviated,
                                              usage: .personWeight))
  }
  
  private var heightString: String {
    let measurement = Measurement(value: Double(user.heightInCentimeters),
                                  unit: UnitLength.centimeters)
    return measurement.formatted(.measurement(width: .narrow,
                                              usage: .personHeight))
  }
  
  private var dietaryPreferencesList: [String] {
    user.dietaryPreferences
      .map(\.name)
      .sorted(by: { $0.localizedCaseInsensitiveCompare($1) == .orderedAscending })
  }
  
  private var allergensList: [String] {
    user.allergens
      .map(\.name)
      .sorted(by: { $0.localizedCaseInsensitiveCompare($1) == .orderedAscending })
  }
}

fileprivate enum Styles {
  
  static let background: Color = .init(uiColor: .systemGroupedBackground)
  
  static let actionsSpacing = AppToken.Primitive.spacing3
  static let actionsBottomPadding = AppToken.Primitive.padding2
}

#Preview {
  @Previewable @State var store = UserStore()
  
  ProfileScene()
    .environment(store)
}
