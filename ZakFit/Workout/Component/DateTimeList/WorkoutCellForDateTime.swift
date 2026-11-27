//
//  WorkoutCellForDateTime.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 25/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

struct WorkoutCellForDateTime: View {
  let workout: Workout
  
  var body: some View {
    HStack(alignment: .center,
           spacing: Styles.horizontalSpacing) {
      thumbnailView
      
      mainView
    }
    .frame(maxWidth: .infinity,
           alignment: .leading)
    .padding(Styles.padding)
  }
  
  private var thumbnailView: some View {
    workout.physicalActivity.icon
      .font(Styles.iconFont)
      .foregroundStyle(Styles.thumbnailForeground)
      .frame(width: Styles.thumbnailSize,
             height: Styles.thumbnailSize)
      .background(Styles.thumbnailForeground.quinary,
                  in: Styles.thumbnailShape)
  }
  
  private var mainView: some View {
    VStack(alignment: .leading,
           spacing: Styles.verticalSpacing) {
      Text(workout.physicalActivity.name)
        .font(Styles.titleFont)
        .foregroundStyle(Styles.titleColor)
      
      HStack(alignment: .center,
             spacing: Styles.horizontalSpacing) {
        Text(durationString)
          .foregroundStyle(Styles.subtitleColor)
        
        if let energy = workout.energyBurnedInKilocalories,
           energy > 0 {
          Text("\(Image(systemName: "flame.fill")) \(energyString)")
            .foregroundStyle(Styles.energyColor)
        }
      }
             .font(Styles.subtitleFont)
    }
  }
  
  private var durationString: String {
    let duration = Duration.seconds(workout.durationInMinutes * 60)
    
    return duration.formatted(.units(allowed: [.hours, .minutes]))
  }
  
  private var energyString: String {
    let kilocalories = Measurement(value: Double(workout.energyBurnedInKilocalories ?? 0),
                                   unit: UnitEnergy.kilocalories)
    
    return kilocalories.formatted(.measurement(width: .abbreviated,
                                               usage: .workout))
  }
}

fileprivate enum Styles {

  static let padding = AppToken.Primitive.padding3
  
  static let horizontalSpacing = AppToken.Primitive.spacing3
  static let verticalSpacing = AppToken.Primitive.spacing1
  
  static let iconFont: Font = .system(size: 28)
  static let thumbnailSize: Double = 60
  static let thumbnailCornerRadius = AppToken.Primitive.radius2xl
  static let thumbnailShape = RoundedRectangle(cornerRadius: thumbnailCornerRadius)
  static let thumbnailForeground = AppColor.accent
  
  static let titleFont: Font = .system(.title3,
                                       weight: .bold)
  static let titleColor: Color = .primary
  
  static let subtitleFont: Font = .system(.body,
                                          design: .rounded,
                                          weight: .semibold)
  static let subtitleColor: Color = .secondary
  
  static let energyColor = AppColor.calories
}

#Preview {
  VStack(alignment: .leading, spacing: 24) {
    WorkoutCellForDateTime(workout: .init(id: UUID(),
                               physicalActivity: .briskWalking,
                               dateTime: .now,
                               durationInMinutes: 50,
                               energyBurnedInKilocalories: 480))
    .border(.red)
    
    WorkoutCellForDateTime(workout: .init(id: UUID(),
                               physicalActivity: .running,
                               dateTime: .now,
                               durationInMinutes: 30,
                               energyBurnedInKilocalories: nil))
    .border(.red)
    
    WorkoutCellForDateTime(workout: .init(id: UUID(),
                               physicalActivity: .cycling,
                               dateTime: .now,
                               durationInMinutes: 140,
                               energyBurnedInKilocalories: 820))
    .border(.red)
  }
  .padding()
}
