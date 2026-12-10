//
//  SummaryMediumNumberTile.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 10/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

struct SummaryMediumNumberTile: View {
  let icon: Image
  let value: UInt
  let label: String
  
  var body: some View {
    VStack(alignment: .leading,
           spacing: Styles.verticalSpacing) {
      iconView
      
      Text(value.formatted())
        .font(Styles.valueFont)
        .foregroundStyle(Styles.valueColor)
      
      Text(label)
        .font(Styles.labelFont)
        .foregroundStyle(Styles.labelColor)
    }
           .frame(maxWidth: .infinity,
                  alignment: .leading)
           .padding(Styles.padding)
           .background(Styles.background,
                       in: Styles.shape)
  }
  
  private var iconView: some View {
    icon
      .resizable()
      .scaledToFit()
      .foregroundStyle(Styles.iconForeground)
      .frame(width: Styles.iconSize,
             height: Styles.iconSize)
      .frame(width: Styles.iconContainerSize,
             height: Styles.iconContainerSize)
      .background(Styles.iconBackground,
                  in: .circle)
  }
}

fileprivate enum Styles {
  
  static let background: Color = .init(uiColor: .secondarySystemGroupedBackground)
  static let shape = RoundedRectangle(cornerRadius: AppToken.Primitive.radius4xl)
  
  static let padding = AppToken.Primitive.padding4
  
  static let verticalSpacing = AppToken.Primitive.spacing2
  
  static let iconSize: Double = 15
  static let iconContainerSize: Double = 28
  static let iconForeground: Color = .primary
  static let iconBackground: Color = .init(uiColor: .systemGray5)
  
  static let valueFont: Font = .system(size: 32,
                                       weight: .bold).width(.expanded)
  static let valueColor: Color = .primary
  
  static let labelFont: Font = .system(.footnote,
                                       weight: .medium)
  static let labelColor: Color = .primary
}

#Preview {
  HStack(spacing: 16) {
    SummaryMediumNumberTile(icon: AppImage.Icon.tabWorkout.image,
                         value: 17,
                         label: "Entraînements")
    
    SummaryMediumNumberTile(icon: AppImage.Icon.tabMeal.image,
                         value: 9,
                         label: "Repas consommés")
  }
  .padding()
  .background(Color(uiColor: .systemGroupedBackground))
}
