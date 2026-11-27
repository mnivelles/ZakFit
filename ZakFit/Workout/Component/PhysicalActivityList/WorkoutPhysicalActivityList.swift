//
//  WorkoutPhysicalActivityList.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 26/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

struct WorkoutPhysicalActivityList: View {
  let workouts: [Workout]
  
  var body: some View {
    List {
      ForEach(groupedWorkouts, id: \.key) { group in
        Section {
          ForEach(group.values) { workout in
            WorkoutCellForPhysicalActivity(workout: workout)
              .listRowInsets(EdgeInsets())
          }
        } header: {
          SectionHeader(activity: group.key)
        }
      }
    }
  }
  
  private var groupedWorkouts: [(key: PhysicalActivity, values: [Workout])] {
    workouts.groupedPreservingOrder(by: { $0.physicalActivity })
  }
}

fileprivate struct SectionHeader: View {
  let activity: PhysicalActivity
  
  var body: some View {
    HStack(alignment: .center,
           spacing: Styles.sectionHorizontalSpacing) {
      activity.icon
        .resizable()
        .scaledToFit()
        .foregroundStyle(Styles.sectionIconColor)
        .frame(width: Styles.sectionIconWidth,
               height: Styles.sectionIconHeight)
      
      Text(activity.name)
        .font(Styles.sectionLabelFont)
        .foregroundStyle(Styles.sectionLabelColor)
    }
  }
}

fileprivate enum Styles {
  
  static let sectionHorizontalSpacing = AppToken.Primitive.spacing3
  
  static let sectionIconWidth: Double = 32
  static let sectionIconHeight: Double = 36
  static let sectionIconColor = AppColor.accentSecondary
  
  static let sectionLabelFont: Font = .system(.title3,
                                              weight: .semibold)
  static let sectionLabelColor: Color = .primary
}

#Preview {
  WorkoutPhysicalActivityList(workouts: [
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
