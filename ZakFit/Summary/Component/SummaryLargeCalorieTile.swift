//
//  SummaryLargeCalorieTile.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 10/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

struct SummaryLargeCalorieTile: View {
  let icon: Image
  let value: UInt
  let label: String
  var accent: Color = Styles.accentColor
  
  var body: some View {
    HStack(alignment: .center,
           spacing: .zero) {
      
      VStack(alignment: .leading,
             spacing: Styles.verticalSpacing) {
        Text(label)
          .font(Styles.labelFont)
          .foregroundStyle(Styles.labelColor)
        
        HStack(alignment: .lastTextBaseline,
               spacing: Styles.valueUnitSpacing) {
          Text(value.formatted())
            .font(Styles.valueFont)
          
          Text("kcal")
            .font(Styles.unitFont)
        }
               .foregroundStyle(accent)
      }
      
      Spacer(minLength: Styles.horizontalSpacing)
      
      iconView
    }
           .frame(maxWidth: .infinity,
                  alignment: .leading)
           .padding([.top, .horizontal], Styles.padding)
           .padding(.bottom, Styles.paddingBottom)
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
      .background(accent,
                  in: .circle)
  }
}

fileprivate enum Styles {
  
  static let background: Color = .init(uiColor: .secondarySystemGroupedBackground)
  static let shape = RoundedRectangle(cornerRadius: AppToken.Primitive.radius4xl)
  
  static let padding = AppToken.Primitive.padding4
  static let paddingBottom = AppToken.Primitive.padding2
  
  static let accentColor: Color = .green
  
  static let verticalSpacing = AppToken.Primitive.spacing1
  static let horizontalSpacing = AppToken.Primitive.spacing2
  
  static let iconSize: Double = 20
  static let iconContainerSize: Double = 40
  static let iconForeground: Color = .primary
  
  static let valueUnitSpacing = AppToken.Primitive.spacing1
  
  static let valueFont: Font = .system(size: 40,
                                       weight: .bold).width(.expanded)
  
  static let unitFont: Font = .system(.headline,
                                      weight: .semibold)
  
  static let labelFont: Font = .system(.subheadline,
                                       weight: .medium)
  static let labelColor: Color = .primary
}

#Preview {
  VStack(spacing: 16) {
    SummaryLargeCalorieTile(icon: AppImage.Icon.tabMeal.image,
                         value: 1234,
                         label: "Calories consommés")
    
    SummaryLargeCalorieTile(icon: AppImage.Icon.tabProfile.image,
                         value: 21021,
                         label: "Calories consommés",
                         accent: .blue)
  }
  .padding()
  .background(Color(uiColor: .systemGroupedBackground))
}
