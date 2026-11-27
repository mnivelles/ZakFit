//
//  WorkoutFormScene.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 25/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

struct WorkoutFormScene: View {
  @State private var activityType: PhysicalActivity = ActivityCategory.allCases.first?.activities.first ?? .cycling
  @State private var dateTime: Date = .now
  @State private var durationInMinutes: UInt16 = 1
  @State private var energyBurnedInKilocalories: UInt16 = 0
  
  var body: some View {
    NavigationStack {
      Form {
        activityTypeSection
        
        dateTimeSection
        
        durationInMinutesSection
        
        caloriesBurnedSection
      }
      .navigationTitle("Nouvelle activité physique_PLC")
      .toolbarTitleDisplayMode(.inline)
      .toolbar {
        ToolbarItem(placement: .cancellationAction) {
          Button(role: .cancel, action: {})
        }
        
        ToolbarItem(placement: .confirmationAction) {
          Button(role: .confirm, action: {})
        }
      }
    }
  }
  
  private var activityTypeSection: some View {
    Section {
      NavigationLink {
        PhysicalActivityPicker(selection: $activityType)
      } label: {
        LabeledContent("Type d'activité_PLC", value: activityType.name)
      }
    }
  }
  
  private var dateTimeSection: some View {
    Section {
      DatePicker("Date",
                 selection: $dateTime,
                 in: Constraints.Workout.DateTime.range)
    }
  }
  
  private var durationInMinutesSection: some View {
    Section("Durée de l'activité_PLC") {
      Stepper(durationString,
              value: $durationInMinutes,
              in: Constraints.Workout.DurationInMinutes.range)
    }
  }
  
  private var durationString: String {
    let duration = Duration.seconds(60 * durationInMinutes)
    
    return duration.formatted(.units(allowed: [.hours, .minutes]))
  }
  
  private var caloriesBurnedSection: some View {
    Section("Calories brûlées_PLC") {
      Stepper(energyBurnedString,
              value: $energyBurnedInKilocalories,
              in: Constraints.Workout.EnergyBurnedInKilocalories.range,
              step: Constraints.Workout.EnergyBurnedInKilocalories.step)
    }
  }
  
  private var energyBurnedString: String {
    if energyBurnedInKilocalories < 1 {
      return "Non renseigné"
    }
    
    let kilocalories = Measurement(value: Double(energyBurnedInKilocalories),
                                   unit: UnitEnergy.kilocalories)
    
    return kilocalories.formatted(.measurement(width: .abbreviated, usage: .workout))
  }
}

#Preview {
  WorkoutFormScene()
}
