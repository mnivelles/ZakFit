//
//  String+extension.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 20/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import Foundation

extension String {
  var trimmed: String {
    trimmingCharacters(in: .whitespacesAndNewlines)
  }
  
  func capitalizingFirstLetter() -> String {
    return prefix(1).uppercased() + dropFirst()
  }
}
