//
//  MealListScene.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 02/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

struct MealListScene: View {
  @State private var isMealFormPresented: Bool = false
  
  var body: some View {
    Button("Open form") {
      isMealFormPresented.toggle()
    }
    .fullScreenCover(isPresented: $isMealFormPresented) {
      MealFormScene()
    }
  }
}
