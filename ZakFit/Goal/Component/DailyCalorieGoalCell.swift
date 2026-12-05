//
//  DailyCalorieGoalCell.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 05/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

struct DailyCalorieGoalCell: View {
  let kilocalories: UInt16
  
  var body: some View {
    HStack(alignment: .center,
           spacing: .zero) {
      VStack(alignment: .leading,
             spacing: Styles.cellVerticalSpacing) {
        Text("Objectif calorique_PLC")
          .font(Styles.cellTitleFont)
          .foregroundStyle(Styles.cellTitleColor)
        
        Text("Par jour_PLC")
          .font(Styles.cellSubtitleFont)
          .foregroundStyle(Styles.cellSubtitleColor)
      }
      
      Spacer(minLength: Styles.cellHorizontalSpacing)
      
      HStack(alignment: .lastTextBaseline,
             spacing: Styles.caloriesUnitSpacing) {
        Text("\(kilocalories)")
          .font(Styles.caloriesFont)
          .foregroundStyle(Styles.caloriesColor)
        
        Text("kcal_PLC")
          .font(Styles.caloriesUnitFont)
          .foregroundStyle(Styles.caloriesUnitColor)
      }
    }
  }
}

fileprivate enum Styles {
  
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
}

#Preview {
  DailyCalorieGoalCell(kilocalories: 2050)
    .padding()
}
