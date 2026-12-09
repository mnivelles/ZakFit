//
//  DailyMacronutrientGoalCell.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 09/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

struct DailyMacronutrientGoalCell: View {
  let goal: DailyMacronutrientGoalAPI.DailyMacronutrientGoalResponse
  
  var body: some View {
    VStack(alignment: .leading,
           spacing: 8) {
      
      HStack(alignment: .center,
             spacing: .zero) {
        VStack(alignment: .leading,
               spacing: Styles.cellVerticalSpacing) {
          Text(titleString)
            .font(Styles.cellTitleFont)
            .foregroundStyle(Styles.cellTitleColor)
          
          Text("Aujourd'hui_PLC")
            .font(Styles.cellSubtitleFont)
            .foregroundStyle(Styles.cellSubtitleColor)
        }
        
        Spacer(minLength: Styles.cellHorizontalSpacing)
        
        HStack(alignment: .lastTextBaseline,
               spacing: Styles.caloriesUnitSpacing) {
          Text(goal.targetMassInGrams.formatted())
            .font(Styles.caloriesFont)
            .foregroundStyle(Styles.caloriesColor)
            .fixedSize(horizontal: true, vertical: false)
          
          Text("g_PLC")
            .font(Styles.caloriesUnitFont)
            .foregroundStyle(Styles.caloriesUnitColor)
            .fixedSize(horizontal: true, vertical: false)
        }
      }
      
      ProgressBar(current: Double(goal.currentMassInGrams),
                  total: Double(goal.targetMassInGrams),
                  foregroundColor: categoryColor)
      
      Text("\(goal.currentMassInGrams.formatted()) / \(goal.targetMassInGrams.formatted()) g_PLC")
        .font(Styles.progressFont)
    }
  }
  
  private var titleString: String {
    switch goal.category {
    case .carbohydrates:
      "Objectif de glucides_PLC"
    case .fat:
      "Objectif de lipides_PLC"
    case .proteins:
      "Objectif de protéines_PLC"
    }
  }
  
  private var categoryColor: Color {
    switch goal.category {
    case .carbohydrates:
      AppColor.carbohydrates
    case .fat:
      AppColor.fat
    case .proteins:
      AppColor.proteins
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
  
  static let progressFont: Font = .system(.subheadline,
                                          weight: .regular)
}

#Preview {
  List {
    DailyMacronutrientGoalCell(
      goal: .init(
        id: UUID(),
        category: .carbohydrates,
        targetMassInGrams: 120,
        currentMassInGrams: 80
      )
    )
    
    DailyMacronutrientGoalCell(
      goal: .init(
        id: UUID(),
        category: .fat,
        targetMassInGrams: 120,
        currentMassInGrams: 80
      )
    )
    
    DailyMacronutrientGoalCell(
      goal: .init(
        id: UUID(),
        category: .proteins,
        targetMassInGrams: 120,
        currentMassInGrams: 80
      )
    )
  }
}
