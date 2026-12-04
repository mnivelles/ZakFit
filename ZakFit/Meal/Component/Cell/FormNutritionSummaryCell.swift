//
//  FormNutritionSummaryCell.swift
//  ZakFit
//
//  Created by Mathieu Nivelles on 02/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//

import SwiftUI

struct FormNutritionSummaryCell: View {
  let kilocalories: UInt16
  let carbohydrates: Double
  let fat: Double
  let proteins: Double
  
  private let carbohydratesColor = AppColor.carbohydrates
  private let fatColor = AppColor.fat
  private let proteinsColor = AppColor.proteins
  
  var body: some View {
    VStack(alignment: .leading,
           spacing: Styles.verticalSpacing) {
      HStack(alignment: .lastTextBaseline,
             spacing: .zero) {
        Text("Total du repas_PLC")
          .font(Styles.titleFont)
          .foregroundStyle(Styles.titleColor)
        
        Spacer(minLength: Styles.horizontalSpacing)
        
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
      
      SegmentedBar(segments: segments)
      
      HStack(alignment: .top,
             spacing: Styles.horizontalSpacing) {
        GramsLegendItem(label: "Glucides_PLC",
                        grams: carbohydrates,
                        color: carbohydratesColor)
        .frame(maxWidth: .infinity,
               alignment: .leading)
        
        GramsLegendItem(label: "Lipides_PLC",
                        grams: fat,
                        color: fatColor)
        .frame(maxWidth: .infinity,
               alignment: .leading)
        
        GramsLegendItem(label: "Protéines_PLC",
                        grams: proteins,
                        color: proteinsColor)
        .frame(maxWidth: .infinity,
               alignment: .leading)
      }
    }
  }
  
  private var segments: [SegmentedBar.Segment] {
    [
      .init(value: carbohydrates, color: carbohydratesColor),
      .init(value: fat, color: fatColor),
      .init(value: proteins, color: proteinsColor)
    ]
  }
}

fileprivate enum Styles {
  
  static let horizontalSpacing = AppToken.Primitive.spacing2
  static let verticalSpacing = AppToken.Primitive.spacing3
  
  static let titleFont: Font = .system(.headline,
                                       weight: .semibold)
  static let titleColor: Color = .primary
  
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
  VStack {
    FormNutritionSummaryCell(kilocalories: 521,
                carbohydrates: 52,
                fat: 8,
                proteins: 38)
  }
  .padding()
}
