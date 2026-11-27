//
//  Workout.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 25/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import Foundation

struct Workout: Identifiable {
  let id: UUID
  let physicalActivity: PhysicalActivity
  let dateTime: Date
  let durationInMinutes: UInt16
  let energyBurnedInKilocalories: UInt16?
}
