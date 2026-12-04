//
//  ContentView.swift
//  ZakFit
//
//  Created by Mathieu Nivelles on 20/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//

import SwiftUI

struct ContentView: View {
  var body: some View {
    TabView {
      ForEach(AppTab.allCases) { tab in
        Tab(tab.name,
            systemImage: tab.iconName) {
          tab.rootView
        }
      }
    }
  }
}

#Preview {
  @Previewable @State var userStore: UserStore = .init()
  
  ContentView()
    .environment(userStore)
}
  

