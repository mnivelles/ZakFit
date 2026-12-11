//
//  WorkoutDateTimeList.swift
//  ZakFit
//
//  Created by Mathieu Nivelles on 26/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//

import SwiftUI

struct WorkoutDateTimeList: View {
  let workouts: [Workout]
  
  @State private var hasScrolledToLatest = false
  
  var body: some View {
    ScrollViewReader { proxy in
      ScrollView {
        LazyVStack(alignment: .leading,
                   spacing: Styles.sectionsVerticalSpacing) {
          ForEach(groupedWorkouts, id: \.key) { group in
            VStack(alignment: .leading,
                   spacing: Styles.sectionVerticalSpacing) {
              SectionHeader(date: group.key)
              
              WorkoutCellGroupForDateTime(workouts: group.values)
                .padding(.trailing, Styles.horizontalPadding)
                .padding(.leading, Styles.horizontalPadding * 2)
            }
                   .id(group.key)
          }
        }
                   .padding(.bottom)
                   .background(alignment: .leading) {
                     Rectangle()
                       .fill(Styles.lineColor)
                       .frame(width: Styles.lineWidth)
                       .frame(maxHeight: .infinity)
                       .padding(.leading, Styles.horizontalPadding - Styles.lineWidth / 2)
                   }
      }
      .onChange(of: workouts.isEmpty, initial: true) { _, isEmpty in
        if isEmpty {
          hasScrolledToLatest = false
        } else if !hasScrolledToLatest {
          hasScrolledToLatest = true
          scrollToLatest(proxy)
        }
      }
    }
  }
  
  private func scrollToLatest(_ proxy: ScrollViewProxy) {
    guard let latestDay = groupedWorkouts.map(\.key).max() else { return }
    
    DispatchQueue.main.async {
      proxy.scrollTo(latestDay, anchor: .bottom)
    }
  }
  
  private var groupedWorkouts: [(key: Date, values: [Workout])] {
    workouts.groupedPreservingOrder(by: { Calendar.current.startOfDay(for: $0.dateTime) })
  }
}

fileprivate struct SectionHeader: View {
  let date: Date
  
  var body: some View {
    HStack(alignment: .center,
           spacing: .zero) {
      Circle()
        .fill(Styles.dotColor)
        .frame(width: Styles.dotSize,
               height: Styles.dotSize)
        .padding(Styles.dotMargin)
        .background(Styles.background)
      
      Text(dateString)
        .font(Styles.sectionHeaderLabelFont)
    }
  }
  
  private var dateString: String {
    date.formatted(date: .complete, time: .omitted)
  }
}

fileprivate enum Styles {
  
  static let background: Color = Color(uiColor: .systemGroupedBackground)
  
  static let sectionsVerticalSpacing: Double = 24
  
  static let sectionVerticalSpacing: Double = 4
  
  static let horizontalPadding: Double = 16
  
  static let lineWidth: Double = 1
  static let lineColor: Color = .init(uiColor: .systemGray3)
  
  static let dotColor: AnyGradient = AppColor.accentSecondary.gradient
  static let dotSize: Double = 16
  static let dotMargin: Double = 8
  
  static let sectionHeaderLabelFont: Font = .system(.headline,
                                                    weight: .semibold)
}

#Preview {
  WorkoutDateTimeList(workouts: [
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
            physicalActivity: .briskWalking,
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
  .background(Styles.background)
}

