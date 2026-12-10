//
//  UpdateProfileScene.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 06/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import PopupView
import SwiftUI

struct UpdateProfileScene: View {
  @Environment(UserStore.self) private var userStore
  @Environment(\.dismiss) private var dismiss
  
  private let user: User
  private let onSuccess: () -> Void
  
  init(user: User,
       onSuccess: @escaping () -> Void) {
    self.user = user
    self.onSuccess = onSuccess
  }
  
  var body: some View {
    UpdateProfileSceneInternal(user: user,
                               userStore: userStore,
                               close: { dismiss() },
                               onSuccess: onSuccess)
  }
}

struct UpdateProfileSceneInternal: View {
  @State private var vm: UpdateProfileViewModel
  
  @FocusState private var focusedField: Field?
  
  enum Field {
    case firstName
    case lastName
  }
  
  init(user: User,
       userStore: UserStore,
       close: @escaping () -> Void,
       onSuccess: @escaping () -> Void) {
    self._vm = State(initialValue: .init(user: user,
                                         userStore: userStore,
                                         close: close,
                                         onSuccess: onSuccess))
  }
  
  var body: some View {
    NavigationStack {
      VStack {
        Form {
          firstNameSection
          
          lastNameSection
          
          genderSection
          
          birthYearSection
          
          massHeightSection
          
          healthGoalSection
          
          dietaryPreferencesSection
          
          allergensSection
        }
        .onSubmit {
          switch focusedField {
          case .firstName:
            focusedField = .lastName
          case .lastName:
            focusedField = nil
          case nil:
            break
          }
        }
      }
      .navigationTitle("Mise à jour du profil_PLC")
      .toolbarTitleDisplayMode(.inline)
      .toolbar {
        ToolbarItem(placement: .cancellationAction) {
          Button(role: .cancel, action: vm.closeForm)
            .disabled(vm.isLoading)
        }
        
        ToolbarItem(placement: .confirmationAction) {
          Button(role: .confirm, action: vm.updateProfile)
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
  
  private var firstNameSection: some View {
    Section {
      TextField("Prénom_PLC",
                text: $vm.firstName)
      .focused($focusedField, equals: .firstName)
      .autocorrectionDisabled(true)
      .textInputAutocapitalization(.words)
      .textContentType(.name)
      .submitLabel(.next)
    } header: {
      Text("Prénom_PLC")
        .font(Styles.sectionHeaderFont)
    } footer: {
      if vm.firstNameErrorMessages.isNotEmpty {
        FormFieldErrorMessages(vm.firstNameErrorMessages)
      }
    }
    .headerProminence(.increased)
  }
  
  private var lastNameSection: some View {
    Section {
      TextField("Nom_PLC",
                text: $vm.lastName)
      .focused($focusedField, equals: .lastName)
      .autocorrectionDisabled(true)
      .textInputAutocapitalization(.words)
      .textContentType(.familyName)
      .submitLabel(.next)
    } header: {
      Text("Nom_PLC")
        .font(Styles.sectionHeaderFont)
    } footer: {
      if vm.lastNameErrorMessages.isNotEmpty {
        FormFieldErrorMessages(vm.lastNameErrorMessages)
      }
    }
    .headerProminence(.increased)
  }
  
  private var genderSection: some View {
    Section {
      Picker("Genre_PLC",
             selection: $vm.personGender) {
        ForEach(PersonGender.allCases) { current in
          Text(current.name)
            .tag(current)
        }
      }
    }
  }
  
  private var birthYearSection: some View {
    Section {
      Picker("Année de naissance_PLC",
             selection: $vm.birthYear) {
        ForEach(Constraints.User.BirthYear.range, id: \.self) { current in
          Text("\(current)")
            .tag(current)
        }
      }
    }
  }
  
  private var massHeightSection: some View {
    Section {
      Picker("Masse_PLC",
             selection: $vm.massInKilograms) {
        ForEach(Constraints.User.MassInKilograms.range, id: \.self) { current in
          let measurement = Measurement(value: Double(current), unit: UnitMass.kilograms)
          Text(measurement.formatted(.measurement(width: .narrow, usage: .personWeight)))
            .tag(current)
        }
      }
      
      Picker("Taille_PLC",
             selection: $vm.heightInCentimeters) {
        ForEach(Constraints.User.HeightInCentimeters.range, id: \.self) { current in
          let measurement = Measurement(value: Double(current), unit: UnitLength.centimeters)
          Text(measurement.formatted(.measurement(width: .narrow, usage: .personHeight)))
            .tag(current)
        }
      }
    }
  }
  
  private var healthGoalSection: some View {
    Section {
      Picker("Objectif de santé_PLC",
             selection: $vm.healthGoal) {
        ForEach(HealthGoal.allCases) { current in
          Text(current.name)
            .tag(current)
        }
      }
    }
  }
  
  private var dietaryPreferencesSection: some View {
    Section {
      ForEach(DietaryPreference.allCases) { current in
        Toggle(current.name, isOn: binding(for: current))
      }
    } header: {
      Text("Préférences alimentaires")
        .font(Styles.sectionHeaderFont)
    }
    .headerProminence(.increased)
  }
  
  private var allergensSection: some View {
    Section {
      ForEach(Allergen.allCases) { current in
        Toggle(current.name, isOn: binding(for: current))
      }
    } header: {
      Text("Allergènes")
        .font(Styles.sectionHeaderFont)
    }
    .headerProminence(.increased)
  }
  
  private func binding(for preference: DietaryPreference) -> Binding<Bool> {
    Binding {
      vm.dietaryPreferences.contains(preference)
    } set: { isOn in
      if isOn {
        vm.dietaryPreferences.insert(preference)
      } else {
        vm.dietaryPreferences.remove(preference)
      }
    }
  }
  
  private func binding(for allergen: Allergen) -> Binding<Bool> {
    Binding {
      vm.allergens.contains(allergen)
    } set: { isOn in
      if isOn {
        vm.allergens.insert(allergen)
      } else {
        vm.allergens.remove(allergen)
      }
    }
  }
}

fileprivate enum Styles {
  
  static let sectionHeaderFont: Font = .headline
}

#Preview {
  @Previewable @State var userStore = UserStore()
  
  UpdateProfileScene(
    user: .init(
      id: UUID(),
      firstName: "Makoto",
      lastName: "Sawada",
      email: "makoto@sawada.jp",
      personGender: .other,
      birthYear: 2005,
      massInKilograms: 65,
      heightInCentimeters: 180,
      healthGoal: .muscleGain,
      dietaryPreferences: [.highFiber, .highIron],
      allergens: [.sulphurDioxideAndSulphites]
    ),
    onSuccess: {}
  )
    .environment(userStore)
}
