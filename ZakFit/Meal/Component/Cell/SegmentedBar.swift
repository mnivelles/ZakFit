//
//  SegmentedBar.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 02/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

struct SegmentedBar: View {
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

fileprivate enum Styles {
  
  static let segmentBarSpacing: Double = 3
  static let segmentBarHeight: Double = 8
}

#Preview {
  SegmentedBar(segments: [
    .init(value: 25, color: .blue),
    .init(value: 12, color: .green),
    .init(value: 40, color: .yellow),
    .init(value: 7, color: .orange),
  ])
}
