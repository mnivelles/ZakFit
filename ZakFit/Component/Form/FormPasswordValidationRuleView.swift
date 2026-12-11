//
//  FormPasswordValidationRuleView.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 20/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

struct FormPasswordValidationRuleView: View {
  let label: String
  let isValid: Bool
  
  init(label: String,
       isValid: Bool) {
    self.label = label
    self.isValid = isValid
  }
  
  init(label: LocalizedStringResource,
       isValid: Bool) {
    self.label = String(localized: label)
    self.isValid = isValid
  }
  
  var body: some View {
    HStack(alignment: .center,
           spacing: Styles.iconRuleSpacing) {
      AppImage.Icon.passwordRuleIsValid.image
        .font(Styles.ruleIconFont)
        .foregroundStyle(isValid
                         ? Styles.ruleIsValidColor
                         : Styles.ruleIconIsInvalidColor)
      
      Text(label)
        .font(isValid
              ? Styles.ruleIsValidFont
              : Styles.ruleIsInvalidFont)
        .foregroundStyle(isValid
                         ? Styles.ruleIsValidColor
                         : Styles.ruleIsInvalidColor)
    }
  }
}

fileprivate enum Styles {
  
  static let iconRuleSpacing = AppToken.Primitive.spacing2
  
  static let ruleIsValidFont: Font = .system(.subheadline,
                                             weight: .medium)
  static let ruleIsInvalidFont: Font = .system(.subheadline,
                                               weight: .regular)
  static let ruleIsValidColor = AppColor.success
  static let ruleIsInvalidColor: Color = .primary
  
  static let ruleIconFont: Font = .system(.subheadline,
                                          weight: .medium)
  static let ruleIconIsInvalidColor: Color = .secondary
}

#Preview {
  VStack(alignment: .leading, spacing: 12) {
    FormPasswordValidationRuleView(label: "Fugiat Facere",
                               isValid: false)
    
    FormPasswordValidationRuleView(label: "Possimus Quia",
                               isValid: true)
  }
  .padding()
}
