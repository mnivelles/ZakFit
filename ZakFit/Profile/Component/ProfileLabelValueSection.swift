//
//  ProfileLabelValueSection.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 27/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

struct ProfileLabelValueSection: View {
  let items: [Item]
  
  struct Item: Identifiable {
    let id = UUID()
    let label: String
    let value: String
    
    init(label: String, value: String) {
      self.label = label
      self.value = value
    }
    
    init(label: LocalizedStringResource, value: LocalizedStringResource) {
      self.label = String(localized: label)
      self.value = String(localized: value)
    }
  }
  
  var body: some View {
    VStack(alignment: .leading,
           spacing: .zero) {
      ForEach(items) { item in
        LabeledContent(item.label, value: item.value)
          .padding(.horizontal, Styles.padding)
          .padding(.vertical, Styles.padding)
        
        if item.id != items.last?.id {
          Divider()
            .padding(.horizontal, Styles.padding)
        }
      }
    }
           .background(Styles.background,
                       in: Styles.shape)
  }
}

fileprivate enum Styles {
  
  static let shape = RoundedRectangle(cornerRadius: 28)
  static let background: Color = Color(uiColor: .secondarySystemGroupedBackground)
  
  static let padding = AppToken.Primitive.padding4
}

#Preview {
  ProfileLabelValueSection(items: [
    .init(label: "Genre", value: "Homme"),
    .init(label: "Année de naissance", value: "2001")
  ])
    .padding()
    .background(Color.yellow)
}
