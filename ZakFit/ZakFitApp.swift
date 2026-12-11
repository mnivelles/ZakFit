//
//  ZakFitApp.swift
//  ZakFit
//
//  Created by Mathieu Nivelles on 20/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//

import SwiftUI

@main
struct ZakFitApp: App {
  @State private var userStore: UserStore = .init()
  
  var body: some Scene {
    WindowGroup {
      ContentView()
        .environment(userStore)
    }
  }
}
