//
//  DailyMacronutrientGoalFormScene.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 09/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import PopupView
import SwiftUI

struct DailyMacronutrientGoalFormScene: View {
  @Environment(UserStore.self) private var userStore
  @Environment(\.dismiss) private var dismiss
  
  var body: some View {
    DailyMacronutrientGoalFormSceneInternal(userStore: userStore,
                                            close: { dismiss() })
  }
}

struct DailyMacronutrientGoalFormSceneInternal: View {
  @State private var vm: DailyMacronutrientGoalFormViewModel
  
  init(userStore: UserStore,
       close: @escaping () -> Void) {
    self._vm = State(initialValue: .init(userStore: userStore,
                                         close: close))
  }
  
  var body: some View {
    NavigationStack {
      VStack {
        Form {
          categorySection
          
          massInGramsSection
        }
      }
      .navigationTitle("Objectif de macronutriments_PLC")
      .toolbarTitleDisplayMode(.inline)
      .toolbar {
        ToolbarItem(placement: .cancellationAction) {
          Button(role: .cancel, action: vm.closeForm)
            .disabled(vm.isLoading)
        }
        
        ToolbarItem(placement: .confirmationAction) {
          Button(role: .confirm, action: vm.saveGoal)
            .disabled(vm.isLoading)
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
        .autohideIn(3.2)
        .closeOnTapOutside(true)
    }
  }
  
  private var categorySection: some View {
    Section {
      Picker("Type_PLC",
             selection: $vm.category) {
        ForEach(DailyMacronutrientGoal.Category.allCases) {
          Text($0.name)
            .tag($0)
        }
      }
    }
  }
  
  private var massInGramsSection: some View {
    Section {
      Stepper(vm.massInGramsString,
              value: $vm.massInGrams,
              in: Constraints.MacronutrientGoal.MassInGrams.range,
              step: vm.massInGramsStep)
    }
  }
}

#Preview {
  @Previewable @State var userStore = UserStore()
  
  DailyMacronutrientGoalFormScene()
    .environment(userStore)
}
