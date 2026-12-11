//
//  ProfileSection.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 27/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

struct ProfileSection: View {
  private let title: String
  private let content: AnyView
  
  init(title: String,
       content: () -> some View) {
    self.title = title
    self.content = AnyView(content())
  }
  
  var body: some View {
    VStack(alignment: .leading,
           spacing: Styles.verticalSpacing) {
      ProfileSectionTitle(title)
        .padding(.leading, Styles.titleLeadingPadding)
      
      content
    }
  }
}

fileprivate enum Styles {
  static let verticalSpacing = AppToken.Primitive.spacing1
  static let titleLeadingPadding = AppToken.Primitive.padding4
}

#Preview {
  ProfileSection(title: "Préférences alimentaires") {
    ProfileChipSection(items: [
      "Cumque Quia",
      "Porro",
      "Libero Exercitation"
    ])
  }
  .padding(16)
  .background(Color.yellow)
}
