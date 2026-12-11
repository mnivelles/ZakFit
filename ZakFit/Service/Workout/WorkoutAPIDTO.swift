//
//  WorkoutAPIDTO.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 26/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import Foundation

extension WorkoutAPI {
  struct WorkoutRequest: Encodable {
    let physicalActivity: PhysicalActivity
    let dateTime: Date
    let durationInMinutes: UInt16
    let energyBurnedInKilocalories: UInt16?
  }
  
  struct WorkoutResponse: Decodable {
    let id: UUID
    let physicalActivity: PhysicalActivity
    let dateTime: Date
    let durationInMinutes: UInt16
    let energyBurnedInKilocalories: UInt16?
  }
}

extension WorkoutAPI.WorkoutResponse {
  func toModel() -> Workout {
    Workout(
      id: id,
      physicalActivity: physicalActivity,
      dateTime: dateTime,
      durationInMinutes: durationInMinutes,
      energyBurnedInKilocalories: energyBurnedInKilocalories
    )
  }
}
