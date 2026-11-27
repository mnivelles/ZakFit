//
//  WorkoutFilterPicker.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 26/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

struct WorkoutFilterPicker: View {
  @State private var vm: WorkoutFilterPickerViewModel
  
  init(filter: WorkoutListScene.Filter,
       onComplete: @escaping (WorkoutListScene.Filter) -> Void) {
    self._vm = State(initialValue: .init(filter: filter,
                                         onComplete: onComplete))
  }
  
  var body: some View {
    NavigationStack {
      Form {
        sortSection
        
        physicalActivitySection
        
        minimumDurationInMinutesSection
        
        fromToDatesSection
      }
      .navigationTitle("Filtres d'activité_PLC")
      .toolbarTitleDisplayMode(.inline)
      .toolbar {
        ToolbarItem(placement: .topBarLeading) {
          Button("",
                 systemImage: AppImage.Icon.reset.systemName,
                 action: vm.reset)
        }
        
        ToolbarItem(placement: .primaryAction) {
          Button(role: .confirm,
                 action: vm.complete)
        }
      }
    }
    .onChange(of: vm.fromDateTime) { oldValue, newValue in
      if newValue > vm.toDateTime {
        vm.toDateTime = newValue
      }
    }
    .onChange(of: vm.toDateTime) { oldValue, newValue in
      if newValue < vm.fromDateTime {
        vm.fromDateTime = newValue
      }
    }
  }
  
  private var sortSection: some View {
    Section("Tri_PLC") {
      Picker("Trier par_PLC",
             selection: $vm.sort) {
        Text("Par défaut_PLC")
          .tag(Optional<WorkoutListScene.Sort>.none)
        
        ForEach(WorkoutListScene.Sort.allCases) { sort in
          Text(sort.name)
            .tag(sort)
        }
      }
    }
  }
  
  private var physicalActivitySection: some View {
    Section("Activité_PLC") {
      Toggle("Type d'activité_PLC",
             isOn: $vm.hasPhysicalActivity)
      
      if vm.hasPhysicalActivity {
        NavigationLink {
          PhysicalActivityPicker(selection: $vm.physicalActivity)
        } label: {
          LabeledContent("", value: vm.physicalActivity.name)
        }
      }
    }
  }
  
  private var minimumDurationInMinutesSection: some View {
    Section("Durée_PLC") {
      Toggle("Durée minimale_PLC",
             isOn: $vm.hasMinimumDurationInMinutes)
      
      if vm.hasMinimumDurationInMinutes {
        Stepper(durationString,
                value: $vm.minimumDurationInMinutes,
                in: Constraints.Workout.DurationInMinutes.range)
      }
    }
  }
  
  private var durationString: String {
    let duration = Duration.seconds(60 * vm.minimumDurationInMinutes)
    
    return duration.formatted(.units(allowed: [.hours, .minutes]))
  }
  
  private var fromToDatesSection: some View {
    Section("Période_PLC") {
      Toggle("À partir du_PLC",
             isOn: $vm.hasFromDateTime)
      
      if vm.hasFromDateTime {
        DatePicker("",
                   selection: $vm.fromDateTime,
                   in: Constraints.Workout.DateTime.range,
                   displayedComponents: [.date])
      }
      
      Toggle("Jusqu'au_PLC",
             isOn: $vm.hasToDateTime)
      
      if vm.hasToDateTime {
        DatePicker("",
                   selection: $vm.toDateTime,
                   in: Constraints.Workout.DateTime.range,
                   displayedComponents: [.date])
      }
    }
  }
}

#Preview {
  WorkoutFilterPicker(filter: .init(),
                      onComplete: { print($0) })
}
