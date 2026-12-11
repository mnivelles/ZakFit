//
//  CheckablePhysicalActivity.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 07/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

struct CheckablePhysicalActivity: View {
  private let activity: PhysicalActivity
  private let isOn: Bool
  private let action: () -> Void
  
  init(_ activity: PhysicalActivity,
       isOn: Bool,
       action: @escaping () -> Void) {
    self.activity = activity
    self.isOn = isOn
    self.action = action
  }
  
  var body: some View {
    Button(action: action) {
      HStack(alignment: .center,
             spacing: Styles.horizontalSpacing) {
        AppImage.Icon.pickerIsOn.image
          .font(Styles.checkIndicatorFont)
          .foregroundStyle(Styles.isItemOnColor)
          .opacity(isOn ? 1 : 0)
        
        Label {
          Text(activity.name)
            .foregroundStyle(.primary)
            .fixedSize(horizontal: false, vertical: true)
        } icon: {
          activity.icon
            .font(Styles.iconFont)
            .foregroundStyle(iconForeground)
            .frame(width: Styles.iconContainerSize,
                   height: Styles.iconContainerSize)
            .background(iconBackground.gradient,
                        in: Styles.iconContainerShape)
        }
      }
             .frame(maxWidth: .infinity, alignment: .leading)
             .contentShape(.rect)
    }
    .buttonStyle(.plain)
  }
  
  private var iconBackground: Color {
    isOn ? Styles.isItemOnColor : Color(uiColor: .systemGray)
  }
  
  private var iconForeground: Color {
    isOn ? .white : Color(uiColor: .systemGray6)
  }
}

fileprivate enum Styles {
  static let horizontalSpacing = AppToken.Primitive.spacing4
  
  static let checkIndicatorFont: Font = .system(.title3,
                                                weight: .semibold)
  
  static let isItemOnColor = AppColor.accent
  
  static let iconContainerSize: Double = 40
  static let iconContainerShape = RoundedRectangle(cornerRadius: AppToken.Primitive.radiusXl)
  static let iconFont: Font = .system(size: 18)
}

#Preview {
  VStack(spacing: 24) {
    CheckablePhysicalActivity(.cycling,
                              isOn: true,
                              action: {})
    
    CheckablePhysicalActivity(.boxing,
                              isOn: false,
                              action: {})
  }
}
