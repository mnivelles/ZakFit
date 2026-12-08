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
              CheckablePhysicalActivity(activity,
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

#Preview {
  @Previewable @State var selection: PhysicalActivity = .cycling
  
  PhysicalActivityPicker(selection: $selection)
}
