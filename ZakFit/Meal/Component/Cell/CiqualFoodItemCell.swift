//
//  CiqualFoodItemCell.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 03/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

struct CiqualFoodItemCell: View {
  let name: String
  let category: String
  let massInGrams: UInt16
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
        VStack(alignment: .leading,
               spacing: Styles.titleSubtitleSpacing) {
          Text(name)
            .font(Styles.titleFont)
            .foregroundStyle(Styles.titleColor)
          
          Text(category)
            .font(Styles.subtitleFont)
            .foregroundStyle(Styles.subtitleColor)
        }
        
        Spacer(minLength: Styles.horizontalSpacing)
        
        VStack(alignment: .trailing,
               spacing: .zero) {
          HStack(alignment: .lastTextBaseline,
                 spacing: Styles.caloriesUnitSpacing) {
            Text("\(kilocalories)")
              .font(Styles.caloriesFont)
              .foregroundStyle(Styles.caloriesColor)
            
            Text("kcal_PLC")
              .font(Styles.caloriesUnitFont)
              .foregroundStyle(Styles.caloriesUnitColor)
          }
          
          Text("\(massInGrams) g_PLC")
            .font(Styles.trailingSubtitleFont)
            .foregroundStyle(Styles.trailingSubtitleColor)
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
           .frame(maxWidth: .infinity, alignment: .leading)
           .contentShape(.rect)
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
  
  static let titleSubtitleSpacing = AppToken.Primitive.spacing1
  
  static let titleFont: Font = .system(.headline,
                                       weight: .semibold)
  static let titleColor: Color = .primary
  
  static let subtitleFont: Font = .system(.subheadline,
                                          weight: .regular)
  static let subtitleColor: Color = .secondary
  
  static let caloriesUnitSpacing = AppToken.Primitive.spacing1
  static let caloriesFont: Font = .system(.title2,
                                          design: .rounded,
                                          weight: .bold)
  static let caloriesColor: Color = .primary
  static let caloriesUnitFont: Font = .system(.body,
                                              design: .rounded,
                                              weight: .semibold)
  static let caloriesUnitColor: Color = .secondary
  
  static let trailingSubtitleFont: Font = .system(.subheadline,
                                                  design: .rounded,
                                                  weight: .semibold)
  static let trailingSubtitleColor: Color = .secondary
}

#Preview {
  VStack {
    CiqualFoodItemCell(
      name: "Flocons d'avoine",
      category: "Céréales",
      massInGrams: 120,
      kilocalories: 350,
      carbohydrates: 7,
      fat: 16,
      proteins: 18
    )
  }
  .padding()
}
