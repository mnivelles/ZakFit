//
//  SummaryPeriodNavigator.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 10/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

struct SummaryPeriodNavigator: View {
  let label: String
  let onPrevious: () -> Void
  let previousDisabled: Bool
  let onNext: () -> Void
  let nextDisabled: Bool
  
  init(label: String,
       onPrevious: @escaping () -> Void,
       previousDisabled: Bool = false,
       onNext: @escaping () -> Void,
       nextDisabled: Bool = false) {
    self.label = label
    self.onPrevious = onPrevious
    self.previousDisabled = previousDisabled
    self.onNext = onNext
    self.nextDisabled = nextDisabled
  }
  
  var body: some View {
    HStack(alignment: .center,
           spacing: Styles.horizontalSpacing) {
      GlassIconButton(icon: AppImage.Icon.back.image,
                      action: onPrevious)
      .disabled(previousDisabled)
      
      Spacer(minLength: Styles.horizontalSpacing)
      
      Text(label)
        .font(Styles.labelFont)
        .foregroundStyle(Styles.labelColor)
      
      Spacer(minLength: Styles.horizontalSpacing)
      
      GlassIconButton(icon: AppImage.Icon.next.image,
                      action: onNext)
      .disabled(nextDisabled)
    }
  }
}

fileprivate enum Styles {
  
  static let horizontalSpacing = AppToken.Primitive.spacing2
  
  static let labelFont: Font = .system(.headline,
                                       weight: .semibold)
  static let labelColor: Color = .primary
}

#Preview {
  VStack(alignment: .leading,
         spacing: 24) {
    SummaryPeriodNavigator(label: "Novembre 2026",
                        onPrevious: {},
                        onNext: {})
    
    SummaryPeriodNavigator(label: "Novembre 2026",
                        onPrevious: {},
                        previousDisabled: true,
                        onNext: {},
                        nextDisabled: true)
  }
         .padding()
         .background(Color(uiColor: .systemGroupedBackground))
}
