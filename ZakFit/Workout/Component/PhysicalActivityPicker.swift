//
//  PhysicalActivityPicker.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 24/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

struct PhysicalActivityPicker: View {
  @Binding var selection: PhysicalActivity
  
  var body: some View {
    NavigationStack {
      List {
        ForEach(ActivityCategory.allCases) { category in
          Section(category.name) {
            ForEach(category.activities) { activity in
              CheckableLabel(activity.name,
                             isOn: selection == activity) {
                selection = activity
              }
            }
          }
          .headerProminence(.increased)
        }
      }
      .navigationTitle("Choisir un type d'activité_PLC")
      .toolbarTitleDisplayMode(.inline)
    }
  }
}

fileprivate struct CheckableLabel: View {
  let label: String
  let isOn: Bool
  let action: () -> Void
  
  init(_ label: String, isOn: Bool, action: @escaping () -> Void) {
    self.label = label
    self.isOn = isOn
    self.action = action
  }
  
  var body: some View {
    Button(action: action) {
      Label {
        Text(label)
          .foregroundStyle(.primary)
          .fixedSize(horizontal: false, vertical: true)
      } icon: {
        AppImage.Icon.pickerIsOn.image
          .font(Styles.checkIndicatorFont)
          .foregroundStyle(Styles.isItemOnColor)
          .opacity(isOn ? 1 : 0)
      }
      .frame(maxWidth: .infinity, alignment: .leading)
      .contentShape(.rect)
    }
    .buttonStyle(.plain)
  }
}

fileprivate enum Styles {
  static let checkIndicatorFont: Font = .system(.body,
                                                weight: .semibold)
  
  static let isItemOnColor = AppColor.accent
}

#Preview {
  @Previewable @State var selection: PhysicalActivity = .cycling
  
  PhysicalActivityPicker(selection: $selection)
}
