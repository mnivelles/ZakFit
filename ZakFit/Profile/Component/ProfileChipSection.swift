//
//  ProfileChipSection.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 27/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import Flow
import SwiftUI

struct ProfileChipSection: View {
  let items: [String]
  
  var body: some View {
    HFlow(itemSpacing: Styles.spacing,
          rowSpacing: Styles.spacing) {
      ForEach(items, id: \.self) { item in
        ProfileChip(label: item)
      }
    }
    .frame(maxWidth: .infinity,
           alignment: .leading)
    .padding(Styles.padding)
    .background(Styles.background,
                in: Styles.shape)
  }
}

fileprivate struct ProfileChip: View {
  let label: String
  
  var body: some View {
    Text(label)
      .font(Styles.labelFont)
      .foregroundStyle(Styles.labelColor)
      .padding(.horizontal, Styles.chipHorizontalPadding)
      .frame(height: Styles.chipHeight)
      .background(Styles.chipColor.quinary,
                  in: Styles.chipShape)
  }
}

fileprivate enum Styles {
  static let shape = RoundedRectangle(cornerRadius: 28)
  static let background: Color = Color(uiColor: .secondarySystemGroupedBackground)
  
  static let spacing = AppToken.Primitive.spacing2
  static let padding = AppToken.Primitive.padding4
  
  static let chipShape = Capsule()
  static let chipColor = AppColor.accent
  
  static let chipHeight: Double = 32
  static let chipHorizontalPadding = AppToken.Primitive.padding3
  
  static let labelFont: Font = .system(.subheadline,
                                       weight: .medium)
  static let labelColor: Color = .primary
}

#Preview {
  ProfileChipSection(items: [
    "Cumque Quia",
    "Porro",
    "Libero Exercitation"
  ])
  .padding(16)
  .background(Color.yellow)
}
