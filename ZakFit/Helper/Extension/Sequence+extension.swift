//
//  Sequence+extension.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 26/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//

import Foundation

extension Sequence {
  func groupedPreservingOrder<Key: Hashable>(
    by keyForValue: (Element) -> Key
  ) -> [(key: Key, values: [Element])] {
    var order: [Key] = []
    var groups: [Key: [Element]] = [:]
    
    for element in self {
      let key = keyForValue(element)
      if groups[key] == nil {
        order.append(key)
      }
      groups[key, default: []].append(element)
    }
    return order.map { ($0, groups[$0]!) }
  }
}
