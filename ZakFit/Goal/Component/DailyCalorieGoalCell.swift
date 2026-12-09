//
//  DailyCalorieGoalCell.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 05/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

struct DailyCalorieGoalCell: View {
  let current: UInt16
  let target: UInt16
  
  var body: some View {
    VStack(alignment: .leading,
           spacing: 8) {
      
      HStack(alignment: .center,
             spacing: .zero) {
        VStack(alignment: .leading,
               spacing: Styles.cellVerticalSpacing) {
          Text("Objectif calorique_PLC")
            .font(Styles.cellTitleFont)
            .foregroundStyle(Styles.cellTitleColor)
          
          Text("Aujourd'hui_PLC")
            .font(Styles.cellSubtitleFont)
            .foregroundStyle(Styles.cellSubtitleColor)
        }
        
        Spacer(minLength: Styles.cellHorizontalSpacing)
        
        HStack(alignment: .lastTextBaseline,
               spacing: Styles.caloriesUnitSpacing) {
          Text(target.formatted())
            .font(Styles.caloriesFont)
            .foregroundStyle(Styles.caloriesColor)
            .fixedSize(horizontal: true, vertical: false)
          
          Text("kcal_PLC")
            .font(Styles.caloriesUnitFont)
            .foregroundStyle(Styles.caloriesUnitColor)
            .fixedSize(horizontal: true, vertical: false)
        }
      }
      
      ProgressBar(current: Double(current),
                  total: Double(target),
                  foregroundColor: Styles.accentColor)
      
      Text("\(current.formatted()) / \(target.formatted()) kcal_PLC")
        .font(Styles.progressFont)
    }
  }
}

fileprivate enum Styles {
  
  static let accentColor = AppColor.calories
  
  static let cellHorizontalSpacing = AppToken.Primitive.spacing2
  static let cellVerticalSpacing = AppToken.Primitive.spacing1
  
  static let cellTitleFont: Font = .system(.headline,
                                           weight: .semibold)
  static let cellTitleColor: Color = .primary
  
  static let cellSubtitleFont: Font = .system(.subheadline,
                                              weight: .regular)
  static let cellSubtitleColor: Color = .secondary
  
  static let caloriesUnitSpacing = AppToken.Primitive.spacing1
  static let caloriesFont: Font = .system(.largeTitle,
                                          design: .rounded,
                                          weight: .bold)
  static let caloriesColor: Color = .primary
  static let caloriesUnitFont: Font = .system(.body,
                                              design: .rounded,
                                              weight: .semibold)
  static let caloriesUnitColor: Color = .secondary
  
  static let progressFont: Font = .system(.subheadline,
                                          weight: .regular)
}

#Preview {
  DailyCalorieGoalCell(current: 1800, target: 2050)
    .padding()
}
