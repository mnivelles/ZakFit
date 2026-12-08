//
//  PhysicalActivityMultiplePicker.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 24/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

struct PhysicalActivityMultiplePicker: View {
  @Binding var selection: Set<PhysicalActivity>
  
  var body: some View {
    NavigationStack {
      List {
        ForEach(ActivityCategory.allCases) { category in
          Section(category.name) {
            ForEach(category.activities) { activity in
              CheckablePhysicalActivity(activity,
                                        isOn: isActivityOn(activity)) {
                toggleActivity(activity)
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
  
  private func isActivityOn(_ activity: PhysicalActivity) -> Bool {
    selection.contains(activity)
  }
  
  private func toggleActivity(_ activity: PhysicalActivity) {
    if isActivityOn(activity) {
      selection.remove(activity)
    } else {
      selection.insert(activity)
    }
  }
}

#Preview {
  @Previewable @State var selection: Set<PhysicalActivity> = [.cycling, .briskWalking, .running]
  
  PhysicalActivityMultiplePicker(selection: $selection)
}
