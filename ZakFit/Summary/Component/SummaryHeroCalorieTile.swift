//
//  SummaryHeroCalorieTile.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 10/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

struct SummaryHeroCalorieTile: View {
  let icon: Image
  let value: UInt
  let label: String
  let dailyCalories: [UInt]
  let maxDailyCalories: UInt
  let labels: [Int: String]
  var accent: Color = Styles.accentColor
  
  var body: some View {
    VStack(alignment: .leading,
           spacing: Styles.verticalSpacing) {
      topRow
      
      bottomRow
      
      DailyCaloriesBarChart(values: dailyCalories,
                            maxValue: maxDailyCalories,
                            labels: labels,
                            minHeight: Styles.barChartMinHeight,
                            cornerRadius: barCornerRadius,
                            activeColor: accent,
                            zeroColor: accent.opacity(0.4))
      .frame(maxWidth: .infinity, alignment: .leading)
      .frame(height: Styles.barChartHeight)
    }
           .frame(maxWidth: .infinity,
                  alignment: .leading)
           .padding([.top, .horizontal], Styles.padding)
           .padding(.bottom, Styles.paddingBottom)
           .background(Styles.background,
                       in: Styles.shape)
  }
  
  private var topRow: some View {
    HStack(alignment: .center,
           spacing: Styles.topRowSpacing) {
      iconView
      
      Text(label)
        .font(Styles.labelFont)
        .foregroundStyle(Styles.labelColor)
    }
  }
  
  private var iconView: some View {
    icon
      .resizable()
      .scaledToFit()
      .foregroundStyle(Styles.iconForeground)
      .frame(width: Styles.iconSize,
             height: Styles.iconSize)
      .frame(width: Styles.iconContainerSize,
             height: Styles.iconContainerSize)
      .background(accent,
                  in: .circle)
  }
  
  private var bottomRow: some View {
    HStack(alignment: .lastTextBaseline,
           spacing: Styles.valueUnitSpacing) {
      Text(value.formatted())
        .font(Styles.valueFont)
      
      Text("kcal")
        .font(Styles.unitFont)
    }
    .foregroundStyle(accent)
  }
  
  private var barCornerRadius: Double {
    if dailyCalories.count <= 10 {
      Styles.barChartWeekCornerRadius
    } else {
      Styles.barChartMonthCornerRadius
    }
  }
}

fileprivate enum Styles {
  
  static let background: Color = .init(uiColor: .secondarySystemGroupedBackground)
  static let shape = RoundedRectangle(cornerRadius: AppToken.Primitive.radius4xl)
  
  static let padding = AppToken.Primitive.padding4
  static let paddingBottom = padding
  
  static let accentColor: Color = .orange
  
  static let verticalSpacing = AppToken.Primitive.spacing2
  
  static let topRowSpacing = AppToken.Primitive.spacing2
  
  static let iconSize: Double = 15
  static let iconContainerSize: Double = 28
  static let iconForeground: Color = .primary
  
  static let labelFont: Font = .system(.subheadline,
                                       weight: .medium)
  static let labelColor: Color = .primary
  
  static let valueUnitSpacing = AppToken.Primitive.spacing1
  
  static let valueFont: Font = .system(size: 56,
                                       weight: .bold).width(.expanded)
  
  static let unitFont: Font = .system(.headline,
                                      weight: .semibold)
  
  static let barChartHeight: Double = 64
  static let barChartMinHeight: Double = 5
  static let barChartMonthCornerRadius: Double = 3
  static let barChartWeekCornerRadius: Double = 8
}

#Preview {
  VStack(spacing: 16) {
    SummaryHeroCalorieTile(icon: AppImage.Icon.tabMeal.image,
                           value: 1234,
                           label: "Calories consommés",
                           dailyCalories: [200, 120, 90, 220, 0, 50, 100],
                           maxDailyCalories: 200,
                           labels: DailyCaloriesBarChart.weekdayLabels())
    
    SummaryHeroCalorieTile(icon: AppImage.Icon.tabProfile.image,
                           value: 21021,
                           label: "Calories consommés",
                           dailyCalories: [200, 120, 90, 220, 20, 0, 100],
                           maxDailyCalories: 300,
                           labels: DailyCaloriesBarChart.weekdayLabels(),
                           accent: .blue)
    
    SummaryHeroCalorieTile(icon: AppImage.Icon.tabWorkout.image,
                           value: 21021,
                           label: "Calories consommés",
                           dailyCalories: [200, 120, 90, 220, 20, 0, 100,
                                           200, 120, 90, 220, 20, 0, 100,
                                           200, 120, 90, 220, 20, 0, 100,
                                           200, 120, 90, 220, 20, 0, 100,
                                           0, 0, 260],
                           maxDailyCalories: 260,
                           labels: DailyCaloriesBarChart.monthMilestoneLabels,
                           accent: .green)
  }
  .padding()
  .background(Color(uiColor: .systemGroupedBackground))
}
