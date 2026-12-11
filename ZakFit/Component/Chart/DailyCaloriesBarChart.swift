//
//  DailyCaloriesBarChart.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 10/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

struct DailyCaloriesBarChart: View {
  let values: [UInt]
  let maxValue: UInt
  var labels: [Int: String] = [:]
  var spacing: CGFloat = 4
  var minHeight: CGFloat = 3
  var cornerRadius: CGFloat = 2
  var activeColor: Color = .primary
  var zeroColor: Color = Color.gray.opacity(0.35)
  var labelFont: Font = .caption2.weight(.medium)
  var labelSpacing: CGFloat = 4
  
  private var hasLabels: Bool {
    !labels.isEmpty
  }
  
  var body: some View {
    GeometryReader { geometry in
      let totalWidth = geometry.size.width
      let count = values.count
      let totalSpacing = spacing * CGFloat(max(count - 1, 0))
      let barWidth = count > 0 ? max((totalWidth - totalSpacing) / CGFloat(count), 0) : 0
      
      VStack(spacing: hasLabels ? labelSpacing : 0) {
        GeometryReader { barsGeometry in
          let barsHeight = barsGeometry.size.height
          let effectiveMinHeight = min(minHeight, barsHeight)
          
          HStack(alignment: .bottom, spacing: spacing) {
            ForEach(Array(values.enumerated()), id: \.offset) { _, value in
              RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                .fill(value > 0 ? activeColor : zeroColor)
                .frame(maxWidth: .infinity)
                .frame(height: barHeight(
                  for: value,
                  availableHeight: barsHeight,
                  effectiveMinHeight: effectiveMinHeight
                ))
            }
          }
          .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottom)
        }
        
        if hasLabels {
          ZStack(alignment: .leading) {
            ForEach(Array(values.enumerated()), id: \.offset) { index, value in
              if let label = labels[index] {
                let barCenterX = CGFloat(index) * (barWidth + spacing) + barWidth / 2
                
                Text(label)
                  .font(labelFont)
                  .foregroundStyle(activeColor)
                  .fixedSize(horizontal: true, vertical: false)
                  .position(x: barCenterX, y: labelLineHeight / 2)
              }
            }
          }
          .frame(height: labelLineHeight)
        }
      }
    }
  }
  
  private var labelLineHeight: CGFloat {
    UIFont.preferredFont(forTextStyle: .caption2).lineHeight
  }
  
  private func barHeight(
    for value: UInt,
    availableHeight: CGFloat,
    effectiveMinHeight: CGFloat
  ) -> CGFloat {
    guard value > 0, maxValue > 0, availableHeight > effectiveMinHeight else {
      return effectiveMinHeight
    }
    
    let ratio = min(CGFloat(value) / CGFloat(maxValue), 1.0)
    let dynamicRange = availableHeight - effectiveMinHeight
    
    return effectiveMinHeight + (dynamicRange * ratio)
  }
}

extension DailyCaloriesBarChart {
  /// [0: "L", 1: "M", ..., 6: "D"]
  static func weekdayLabels(calendar: Calendar = {
    var cal = Calendar(identifier: .gregorian)
    cal.locale = .current
    cal.firstWeekday = 2 // lundi par défaut
    return cal
  }()) -> [Int: String] {
    let symbols = calendar.veryShortWeekdaySymbols // 0 = Dimanche ... 6 = Samedi
    let firstWeekdayIndex = calendar.firstWeekday - 1
    
    var result: [Int: String] = [:]
    for offset in 0..<7 {
      let symbolIndex = (firstWeekdayIndex + offset) % 7
      result[offset] = symbols[symbolIndex].uppercased()
    }
    return result
  }
  
  static let monthMilestoneLabels: [Int: String] = [
    0: "1",
    6: "7",
    13: "14",
    20: "21",
    27: "28"
  ]
}
