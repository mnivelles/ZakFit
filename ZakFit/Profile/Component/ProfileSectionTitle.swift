//
//  ProfileSectionTitle.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 27/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

struct ProfileSectionTitle: View {
  private let title: String
  
  init(_ title: String) {
    self.title = title
  }
  
  var body: some View {
    Text(title)
      .font(Styles.titleFont)
      .foregroundStyle(Styles.titleColor)
  }
}

fileprivate enum Styles {
  
  static let titleFont: Font = .system(.headline,
                                       weight: .semibold)
  static let titleColor: Color = .primary
}

#Preview {
  ProfileSectionTitle("Informations personnelles")
}
