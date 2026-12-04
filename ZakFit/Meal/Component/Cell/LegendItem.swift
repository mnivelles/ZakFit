//
//  GramsLegendItem.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 02/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//

import SwiftUI

struct GramsLegendItem: View {
  let label: String
  let grams: Double
  let color: Color
  
  var body: some View {
    VStack(alignment: .leading,
           spacing: Styles.legendSpacing) {
      HStack(alignment: .center,
             spacing: Styles.legendSpacing) {
        Circle()
          .fill(color)
          .frame(width: Styles.legendDotSize,
                 height: Styles.legendDotSize)
        
        Text(label)
          .font(Styles.legendLabelFont)
          .foregroundStyle(Styles.legendLabelColor)
      }
      
      Text(massString)
        .font(Styles.legendMassFont)
        .foregroundStyle(Styles.legendMassColor)
    }
  }
  
  private var massString: String {
    if grams < 1 {
      return "N/A_PLC"
    }
    
    let measurement = Measurement(value: grams,
                                  unit: UnitMass.grams)
    
    return measurement.formatted(.measurement(width: .abbreviated,
                                              usage: .general))
  }
}

fileprivate enum Styles {
  
  static let legendSpacing = AppToken.Primitive.spacing1
  static let legendLabelFont: Font = .system(.footnote,
                                             weight: .semibold)
  static let legendLabelColor: Color = .secondary
  
  static let legendMassFont: Font = .system(.title3,
                                            weight: .semibold)
  static let legendMassColor: Color = .primary
  
  static let legendDotSize: Double = 9
}
