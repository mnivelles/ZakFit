//
//  ProfileHeader.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 27/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

struct ProfileHeader: View {
  let firstName: String
  let lastName: String
  let email: String
  
  var body: some View {
    VStack(alignment: .center,
           spacing: Styles.verticalSpacing) {
      avatarView
      
      nameView
      
      emailView
    }
    .padding(.horizontal)
  }
  
  private var avatarView: some View {
    Text(initials)
      .font(Styles.initialsFont)
      .foregroundStyle(Styles.initialsColor)
      .frame(width: Styles.avatarSize,
             height: Styles.avatarSize)
      .background(Styles.initialsColor.quinary,
                  in: Styles.avatarShape)
  }
  
  private var initials: String {
    let first = firstName.first ?? "-"
    let second = lastName.first ?? "-"
    
    return "\(first)\(second)".uppercased()
  }
  
  private var nameView: some View {
    Text("\(firstName) \(lastName)")
      .font(Styles.nameFont)
      .foregroundStyle(Styles.nameColor)
  }
  
  private var emailView: some View {
    Text(email)
      .font(Styles.emailFont)
      .foregroundStyle(Styles.emailColor)
  }
}

fileprivate enum Styles {
  
  static let verticalSpacing = AppToken.Primitive.spacing1
  
  static let initialsFont: Font = .system(size: 48,
                                          weight: .semibold,
                                          design: .rounded)
  static let initialsColor = AppColor.accent
  
  static let avatarSize: Double = 96
  static let avatarShape = RoundedRectangle(cornerRadius: 40)
  
  static let nameFont: Font = .system(.title3,
                                      weight: .semibold)
  static let nameColor: Color = .primary
  
  static let emailFont: Font = .system(.body,
                                       weight: .regular)
  static let emailColor: Color = .primary
}

#Preview {
  ProfileHeader(firstName: "Camille",
                lastName: "Durand",
                email: "camille.durand@courriel.fr")
  .padding(32)
  .background(Color(uiColor: .systemGroupedBackground))
}
