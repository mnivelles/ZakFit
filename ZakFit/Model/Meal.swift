//
//  Meal.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 30/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import Foundation

struct Meal: Identifiable {
  let id: UUID
  let category: Meal.Category
  let dateTime: Date
}
