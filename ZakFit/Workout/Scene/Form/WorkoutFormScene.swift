//
//  WorkoutFormScene.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 25/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import PopupView
import SwiftUI

struct WorkoutFormScene: View {
  @Environment(UserStore.self) private var userStore
  @Environment(\.dismiss) private var dismiss
  
  var body: some View {
    WorkoutFormSceneInternal(userStore: userStore,
                             close: { dismiss() })
  }
}

fileprivate struct WorkoutFormSceneInternal: View {
  @State private var vm: WorkoutFormViewModel
  
  init(userStore: UserStore,
       close: @escaping () -> Void) {
    self._vm = State(initialValue: .init(userStore: userStore,
                                         close: close))
  }
  
  var body: some View {
    NavigationStack {
      VStack {
        Form {
          physicalActivitySection
          
          dateTimeSection
          
          durationInMinutesSection
          
          caloriesBurnedSection
        }
      }
      .navigationTitle("Nouvelle activité physique_PLC")
      .toolbarTitleDisplayMode(.inline)
      .toolbar {
        ToolbarItem(placement: .cancellationAction) {
          Button(role: .cancel, action: vm.closeForm)
            .disabled(vm.isLoading)
        }
        
        ToolbarItem(placement: .confirmationAction) {
          Button(role: .confirm, action: vm.createWorkout)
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
  
  private var physicalActivitySection: some View {
    Section {
      NavigationLink {
        PhysicalActivityPicker(selection: $vm.physicalActivity)
      } label: {
        LabeledContent("Type d'activité_PLC",
                       value: vm.physicalActivity.name)
      }
    }
  }
  
  private var dateTimeSection: some View {
    Section {
      DatePicker("Date",
                 selection: $vm.dateTime,
                 in: Constraints.Workout.DateTime.range)
    }
  }
  
  private var durationInMinutesSection: some View {
    Section("Durée de l'activité_PLC") {
      Stepper(durationString,
              value: $vm.durationInMinutes,
              in: Constraints.Workout.DurationInMinutes.range)
    }
  }
  
  private var durationString: String {
    let duration = Duration.seconds(60 * vm.durationInMinutes)
    
    return duration.formatted(.units(allowed: [.hours, .minutes]))
  }
  
  private var caloriesBurnedSection: some View {
    Section("Calories brûlées_PLC") {
      Stepper(energyBurnedString,
              value: $vm.energyBurnedInKilocalories,
              in: Constraints.Workout.EnergyBurnedInKilocalories.range,
              step: Constraints.Workout.EnergyBurnedInKilocalories.step)
    }
  }
  
  private var energyBurnedString: String {
    if vm.energyBurnedInKilocalories < 1 {
      return "Non renseigné"
    }
    
    let kilocalories = Measurement(value: Double(vm.energyBurnedInKilocalories),
                                   unit: UnitEnergy.kilocalories)
    
    return kilocalories.formatted(.measurement(width: .abbreviated, usage: .workout))
  }
}

#Preview {
  @Previewable @State var userStore: UserStore = .init()
  
  WorkoutFormScene()
    .environment(userStore)
}
