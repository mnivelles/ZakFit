//
//  CustomFoodItemCell.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 03/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

struct CustomFoodItemCell: View {
  let name: String
  let kilocalories: UInt16
  let quantity: UInt16
  let quantityUnit: Meal.QuantityUnit
  
  var body: some View {
    HStack(alignment: .center,
           spacing: .zero) {
      Text(name)
        .font(Styles.titleFont)
        .foregroundStyle(Styles.titleColor)
      
      Spacer(minLength: 8)
      
      VStack(alignment: .trailing,
             spacing: .zero) {
        HStack(alignment: .lastTextBaseline,
               spacing: Styles.caloriesUnitSpacing) {
          if kilocalories > 0 {
            Text("\(kilocalories)")
              .font(Styles.caloriesFont)
              .foregroundStyle(Styles.caloriesColor)
            
            Text("kcal_PLC")
              .font(Styles.caloriesUnitFont)
              .foregroundStyle(Styles.caloriesUnitColor)
          }
        }
        
        Text(quantityString)
          .font(Styles.trailingSubtitleFont)
          .foregroundStyle(Styles.trailingSubtitleColor)
      }
    }
           .frame(maxWidth: .infinity, alignment: .leading)
           .contentShape(.rect)
  }
  
  private var quantityString: String {
    guard quantity > 0 else {
      return "N/A"
    }
    
    switch quantityUnit {
    case .gram:
      let measurement = Measurement(value: Double(quantity),
                                    unit: UnitMass.grams)
      return measurement.formatted(.measurement(width: .abbreviated,
                                                usage: .general))
    case .unit:
      return "\(quantity) unité\(quantity > 1 ? "s" : "")"
    }
  }
}

fileprivate enum Styles {
  
  static let titleFont: Font = .system(.headline,
                                       weight: .semibold)
  static let titleColor: Color = .primary
  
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
  List {
    CustomFoodItemCell(
      name: "Mochi au sésame noir",
      kilocalories: 240,
      quantity: 50,
      quantityUnit: .gram
    )
    
    CustomFoodItemCell(
      name: "Mochi au sésame noir",
      kilocalories: 0,
      quantity: 3,
      quantityUnit: .unit
    )
    
    CustomFoodItemCell(
      name: "Mochi au sésame noir",
      kilocalories: 55,
      quantity: 1,
      quantityUnit: .unit
    )
  }
}
