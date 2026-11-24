//
//  SignUpFoodInfos.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 20/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

struct SignUpFoodInfos: View {
  @Binding var vm: SignUpViewModel
  
  var body: some View {
    Form {
      Section("Préférences alimentaires") {
        ForEach(DietaryPreference.allCases) { current in
          Toggle(current.name, isOn: binding(for: current))
        }
      }
      .headerProminence(.increased)
      
      Section("Allergènes") {
        ForEach(Allergen.allCases) { current in
          Toggle(current.name, isOn: binding(for: current))
        }
      }
      .headerProminence(.increased)
    }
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

#Preview {
  @Previewable @State var vm: SignUpViewModel = .init(isFullscreen: false,
                                                      close: {},
                                                      onOpenLogIn: {},
                                                      onAuthenticated: { _ in })
  
  SignUpFoodInfos(vm: $vm)
}
