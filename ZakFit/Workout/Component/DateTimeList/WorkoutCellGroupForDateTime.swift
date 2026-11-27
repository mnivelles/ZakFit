//
//  WorkoutCellGroupForDateTime.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 25/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

struct WorkoutCellGroupForDateTime: View {
  let workouts: [Workout]
  
  var body: some View {
    VStack(alignment: .leading,
           spacing: .zero) {
      ForEach(workouts) {
        WorkoutCellForDateTime(workout: $0)
        
        if $0.id != workouts.last?.id {
          Divider().padding(.leading, 84)
        }
      }
    }
           .background(Styles.background,
                       in: Styles.shape)
  }
}

fileprivate enum Styles {
  
  static let shape = RoundedRectangle(
    cornerRadius: 12 + AppToken.Primitive.radius2xl
  )
  static let background: Color = .init(uiColor: .secondarySystemGroupedBackground)
}

#Preview {
  VStack {
    WorkoutCellGroupForDateTime(workouts: [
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
            energyBurnedInKilocalories: 820)
    ])
  }
  .padding()
  .background(Color(uiColor: .systemGroupedBackground))
}

