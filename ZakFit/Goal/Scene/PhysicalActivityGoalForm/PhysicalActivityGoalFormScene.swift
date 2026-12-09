//
//  PhysicalActivityGoalFormScene.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 07/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import PopupView
import SwiftUI

struct PhysicalActivityGoalFormScene: View {
  @Environment(UserStore.self) private var userStore
  @Environment(\.dismiss) private var dismiss
  
  var body: some View {
    PhysicalActivityGoalFormSceneInternal(userStore: userStore,
                                          close: { dismiss() })
  }
}

struct PhysicalActivityGoalFormSceneInternal: View {
  @State private var vm: PhysicalActivityGoalFormViewModel
  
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
          
          switch vm.category {
          case .trainingFrequency:
            trainingFrequencySection
          case .burnedCalories:
            burnedCaloriesSection
          case .sessionDuration:
            sessionDurationSection
          }
          
          physicalActivitiesSection
        }
      }
      .navigationTitle("Objectif d’activité physique_PLC")
      .toolbarTitleDisplayMode(.inline)
      .toolbar {
        ToolbarItem(placement: .cancellationAction) {
          Button(role: .cancel, action: vm.closeForm)
            .disabled(vm.isLoading)
        }
        
        ToolbarItem(placement: .confirmationAction) {
          Button(role: .confirm, action: vm.createGoal)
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
        ForEach(PhysicalActivityGoal.Category.allCases) {
          Text($0.name)
            .tag($0)
        }
      }
    }
  }
  
  private var physicalActivitiesSection: some View {
    Section {
      NavigationLink {
        PhysicalActivityMultiplePicker(selection: $vm.physicalActivities)
      } label: {
        LabeledContent("Types d'activité_PLC",
                       value: vm.physicalActivitiesString)
      }
    }
  }
  
  private var trainingFrequencySection: some View {
    Section {
      Picker("Récurrence_PLC",
             selection: $vm.trainingFrequencyPeriod) {
        ForEach(PhysicalActivityGoal.Period.trainingFrequencyPeriods) {
          Text($0.name)
            .tag($0)
        }
      }
      
      Stepper(vm.trainingFrequencyValueString,
              value: $vm.trainingFrequencyValue,
              in: vm.trainingFrequencyValueRange,
              step: Constraints.PhysicalActivityGoal.TrainingFrequency.Value.step)
    }
  }
  
  private var burnedCaloriesSection: some View {
    Section {
      Picker("Période_PLC",
             selection: $vm.burnedCaloriesPeriod) {
        ForEach(PhysicalActivityGoal.Period.burnedCaloriesPeriods) {
          Text($0.name)
            .tag($0)
        }
      }
      
      Stepper(vm.burnedCaloriesValueString,
              value: $vm.burnedCaloriesValue,
              in: vm.burnedCaloriesValueRange,
              step: vm.burnedCaloriesValueStep)
    }
  }
  
  private var sessionDurationSection: some View {
    Section {
      Picker("Période_PLC",
             selection: $vm.sessionDurationPeriod) {
        ForEach(PhysicalActivityGoal.Period.sessionDurationPeriods) {
          Text($0.name)
            .tag($0)
        }
      }
      
      Stepper(vm.sessionDurationValueString,
              value: $vm.sessionDurationValue,
              in: vm.sessionDurationValueRange,
              step: vm.sessionDurationValueStep)
    }
  }
}

#Preview {
  @Previewable @State var userStore = UserStore()
  
  PhysicalActivityGoalFormScene()
    .environment(userStore)
}
