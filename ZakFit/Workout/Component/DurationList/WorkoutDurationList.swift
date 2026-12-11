//
//  WorkoutDurationList.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 26/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

struct WorkoutDurationList: View {
  let workouts: [Workout]
  
  var body: some View {
    List {
      ForEach(workouts) { workout in
        WorkoutCellForDuration(workout: workout)
          .listRowInsets(EdgeInsets())
      }
    }
  }
}

#Preview {
  WorkoutDurationList(workouts: [
    .init(id: UUID(),
          physicalActivity: .briskWalking,
          dateTime: .now,
          durationInMinutes: 50,
          energyBurnedInKilocalories: 480),
    .init(id: UUID(),
          physicalActivity: .running,
          dateTime: .now,
          durationInMinutes: 30,
          energyBurnedInKilocalories: nil),
    .init(id: UUID(),
          physicalActivity: .cycling,
          dateTime: .now,
          durationInMinutes: 140,
          energyBurnedInKilocalories: 820),
    
    
      .init(id: UUID(),
            physicalActivity: .yoga,
            dateTime: .now.addingTimeInterval(-3600 * 24 * 2),
            durationInMinutes: 50,
            energyBurnedInKilocalories: 480),
    .init(id: UUID(),
          physicalActivity: .running,
          dateTime: .now.addingTimeInterval(-3600 * 24 * 2),
          durationInMinutes: 30,
          energyBurnedInKilocalories: nil),
    
      .init(id: UUID(),
            physicalActivity: .cycling,
            dateTime: .now.addingTimeInterval(3600 * 24 * 1),
            durationInMinutes: 140,
            energyBurnedInKilocalories: 820)
  ])
}
