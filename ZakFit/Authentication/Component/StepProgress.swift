//
//  StepProgress.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 22/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

struct StepProgress: View {
  private let title: String
  private let current: UInt8
  private let total: UInt8
  
  init(title: String,
       current: UInt8,
       total: UInt8) {
    self.title = title
    self.current = current
    self.total = total
  }
  
  init(title: LocalizedStringResource,
       current: UInt8,
       total: UInt8) {
    self.title = String(localized: title)
    self.current = current
    self.total = total
  }
  
  var body: some View {
    VStack(alignment: .leading,
           spacing: Styles.verticalSpacing) {
      Text(title)
        .font(Styles.titleFont)
      
      StepProgressBar(current: current, total: total)
    }
    .frame(maxWidth: .infinity, alignment: .leading)
  }
}

fileprivate enum Styles {
  static let verticalSpacing = AppToken.Primitive.spacing2
  
  static let titleFont: Font = .system(.headline,
                                       weight: .semibold)
}

#Preview {
  VStack(spacing: 32) {
    StepProgress(title: "Quia Omnis",
                 current: 1,
                 total: 4)
    
    StepProgress(title: "Omnis Quas Autem Culpa",
                 current: 3,
                 total: 5)
  }
  .padding()
  .background(Color(uiColor: .secondarySystemBackground))
}
