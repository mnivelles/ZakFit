//
//  StepProgressBar.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 22/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

struct StepProgressBar: View {
  private let current: UInt8
  private let total: UInt8
  
  init(current: UInt8, total: UInt8) {
    let validTotal = max(1, total)
    let validCurrent = min(current, validTotal)
    
    self.current = validCurrent
    self.total = validTotal
  }
  
  var body: some View {
    ZStack {
      Rectangle()
        .fill(Styles.backgroundIsOff)
      
      ProgressFill(current: Double(current),
                   total: Double(total),
                   spacing: Styles.horizontalSpacing)
      .fill(Styles.backgroundIsOn)
    }
    .frame(height: Styles.height)
    .mask {
      HStack(alignment: .center,
             spacing: Styles.horizontalSpacing) {
        ForEach(1 ... total, id: \.self) { _ in
          Capsule()
        }
      }
    }
    .animation(.smooth, value: current)
  }
}

fileprivate struct ProgressFill: Shape {
  var current: Double
  let total: Double
  let spacing: Double
  
  var animatableData: Double {
    get { current }
    set { current = newValue }
  }
  
  func path(in rect: CGRect) -> Path {
    let segmentWidth = (rect.width - (total - 1) * spacing) / total
    let gaps = max(0, current - 1)
    let width = current * segmentWidth + gaps * spacing
    return Path(CGRect(x: 0,
                       y: 0,
                       width: max(0, width),
                       height: rect.height))
  }
}

fileprivate enum Styles {
  static let horizontalSpacing = AppToken.Primitive.spacing2
  
  static let backgroundIsOn = AppColor.accent
  static let backgroundIsOff: Color = .init(uiColor: .systemGray3)
  
  static let height: Double = 7
}

#Preview {
  @Previewable @State var current: UInt8 = 0
  
  VStack(spacing: 32) {
    StepProgressBar(current: current, total: 5)
    
    StepProgressBar(current: 2, total: 3)
    
    StepProgressBar(current: 4, total: 4)
    
    StepProgressBar(current: 7, total: 6)
    
    Button("Update with random") {
      current = UInt8.random(in: 0...5)
    }
  }
  .padding()
  .background(Color(uiColor: .secondarySystemBackground))
}
