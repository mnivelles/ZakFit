//
//  NutritionSummary.swift
//  ZakFit
//
//  Created by Mathieu Nivelles on 02/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//

import SwiftUI

struct NutritionSummary: View {
  let kilocalories: UInt16
  let carbohydrates: Double
  let fat: Double
  let proteins: Double
  
  private let carbohydratesColor: Color = .cyan
  private let fatColor: Color = .orange
  private let proteinsColor: Color = .green
  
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
        LegendView(label: "Glucides_PLC",
                   grams: carbohydrates,
                   color: carbohydratesColor)
        .frame(maxWidth: .infinity,
               alignment: .leading)
        
        LegendView(label: "Lipides_PLC",
                   grams: fat,
                   color: fatColor)
        .frame(maxWidth: .infinity,
               alignment: .leading)
        
        LegendView(label: "Protéines_PLC",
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


fileprivate struct SegmentedBar: View {
  let segments: [Segment]
  
  private let spacing = Styles.segmentBarSpacing
  
  private var total: Double {
    segments.map(\.value).reduce(0, +)
  }
  
  private var spacingCount: Int {
    let count = filteredSegments.count - 1
    
    return count > 0 ? count : 0
  }
  
  private var filteredSegments: [Segment] {
    segments.filter { $0.value > 0 }
  }
  
  struct Segment: Identifiable {
    let id = UUID()
    let value: Double
    let color: Color
  }
  
  var body: some View {
    GeometryReader { geometry in
      HStack(spacing: spacing) {
        ForEach(filteredSegments) { segment in
          Rectangle()
            .fill(segment.color)
            .frame(
              width: segmentWidth(
                totalWidth: geometry.size.width,
                value: segment.value
              )
            )
        }
      }
      .clipShape(Capsule())
    }
    .frame(height: Styles.segmentBarHeight)
  }
  
  private func segmentWidth(
    totalWidth: CGFloat,
    value: Double
  ) -> CGFloat {
    guard total > 0 else {
      return 0
    }
    
    let availableWidth = totalWidth - spacing * Double(spacingCount)
    
    return availableWidth * CGFloat(value / total)
  }
}

fileprivate struct LegendView: View {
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
      return "N/A"
    }
    
    let measurement = Measurement(value: grams,
                                  unit: UnitMass.grams)
    
    return measurement.formatted(.measurement(width: .abbreviated,
                                              usage: .general))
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
  
  static let segmentBarSpacing: Double = 3
  static let segmentBarHeight: Double = 8
  
  static let legendSpacing = AppToken.Primitive.spacing1
  static let legendLabelFont: Font = .system(.footnote,
                                             weight: .semibold)
  static let legendLabelColor: Color = .secondary
  
  static let legendMassFont: Font = .system(.title3,
                                            weight: .semibold)
  static let legendMassColor: Color = .primary
  
  static let legendDotSize: Double = 9
}

#Preview {
  VStack {
    NutritionSummary(kilocalories: 521,
                carbohydrates: 52,
                fat: 8,
                proteins: 38)
  }
  .padding()
}
