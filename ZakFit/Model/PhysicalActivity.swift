//
//  PhysicalActivity.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 24/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

enum ActivityCategory: String, CaseIterable, Identifiable, Codable {
  case cardio = "cardio"
  case strengthTraining = "strength_training"
  case mobilityAndWellness = "mobility_and_wellness"
  case combatAndExpression = "combat_and_expression"
  case other = "other"
  
  var id: String {
    rawValue
  }

  var name: String {
    switch self {
    case .cardio:
      return "Cardio"
    case .strengthTraining:
      return "Musculation"
    case .mobilityAndWellness:
      return "Mobilité & Bien-être"
    case .combatAndExpression:
      return "Sports de combat & Expression"
    case .other:
      return "Autre"
    }
  }
  
  private static let cache: [ActivityCategory: [PhysicalActivity]] = {
    Dictionary(uniqueKeysWithValues: ActivityCategory.allCases.map { category in
      (category,
       PhysicalActivity.allCases
        .filter { $0.category == category }
        .sorted { $0.name.localizedCaseInsensitiveCompare($1.name) == .orderedAscending })
    })
  }()
  
  var activities: [PhysicalActivity] {
    Self.cache[self] ?? []
  }
}

enum PhysicalActivity: String, CaseIterable, Identifiable, Codable {
  // Cardio
  case running = "running"
  case cycling = "cycling"
  case swimming = "swimming"
  case briskWalking = "brisk_walking"
  case hiking = "hiking"
  case jumpRope = "jump_rope"
  case rowing = "rowing"
  case elliptical = "elliptical"
  case hiit = "hiit"
  
  // Strength Training
  case weightlifting = "weightlifting"
  case freeWeights = "free_weights"
  case resistanceTraining = "resistance_training"
  case bodyweightTraining = "bodyweight_training"
  case crossTraining = "cross_training"
  case coreTraining = "core_training"
  
  // Mobility & Wellness
  case yoga = "yoga"
  case pilates = "pilates"
  case stretching = "stretching"
  case taiChiQiGong = "tai_chi_qi_gong"
  
  // Combat & Expression
  case boxing = "boxing"
  case martialArts = "martial_arts"
  case dance = "dance"
  
  // Other
  case walking = "walking"
  case climbing = "climbing"
  case activeGardening = "active_gardening"
  
  var id: String {
    rawValue
  }
  
  var name: String {
    switch self {
      // Cardio
    case .running:
      return "Course à pied"
    case .cycling:
      return "Vélo"
    case .swimming:
      return "Natation"
    case .briskWalking:
      return "Marche rapide"
    case .hiking:
      return "Randonnée"
    case .jumpRope:
      return "Corde à sauter"
    case .rowing:
      return "Rameur"
    case .elliptical:
      return "Elliptique"
    case .hiit:
      return "HIIT"
      
      // Strength Training
    case .weightlifting:
      return "Haltérophilie"
    case .freeWeights:
      return "Musculation libre (haltères, barres, kettlebells)"
    case .resistanceTraining:
      return "Exercices de résistance (élastiques, machines)"
    case .bodyweightTraining:
      return "Entraînement au poids du corps (pompes, tractions, squats)"
    case .crossTraining:
      return "Cross-training / CrossFit"
    case .coreTraining:
      return "Gainage"
      
      // Mobility & Wellness
    case .yoga:
      return "Yoga"
    case .pilates:
      return "Pilates"
    case .stretching:
      return "Étirements"
    case .taiChiQiGong:
      return "Tai-chi / Qi Gong"
      
      // Combat & Expression
    case .boxing:
      return "Boxe"
    case .martialArts:
      return "Arts martiaux"
    case .dance:
      return "Danse"
      
      // Other
    case .walking:
      return "Marche (promenade, balade quotidienne)"
    case .climbing:
      return "Escalade"
    case .activeGardening:
      return "Jardinage actif"
    }
  }

  var iconName: String {
    switch self {
      // Cardio
    case .running:
      "figure.run"
    case .cycling:
      "figure.outdoor.cycle"
    case .swimming:
      "figure.pool.swim"
    case .briskWalking:
      "figure.walk.motion"
    case .hiking:
      "figure.hiking"
    case .jumpRope:
      "figure.jumprope"
    case .rowing:
      "figure.rower"
    case .elliptical:
      "figure.elliptical"
    case .hiit:
      "figure.highintensity.intervaltraining"
      
      // Strength Training
    case .weightlifting:
      "figure.strengthtraining.traditional"
    case .freeWeights:
      "dumbbell.fill"
    case .resistanceTraining:
      "figure.strengthtraining.functional"
    case .bodyweightTraining:
      "figure.gymnastics"
    case .crossTraining:
      "figure.cross.training"
    case .coreTraining:
      "figure.core.training"
      
      // Mobility & Wellness
    case .yoga:
      "figure.yoga"
    case .pilates:
      "figure.pilates"
    case .stretching:
      "figure.flexibility"
    case .taiChiQiGong:
      "figure.taichi"
      
      // Combat & Expression
    case .boxing:
      "figure.boxing"
    case .martialArts:
      "figure.martial.arts"
    case .dance:
      "figure.dance"
      
      // Other
    case .walking:
      "figure.walk"
    case .climbing:
      "figure.climbing"
    case .activeGardening:
      "leaf.fill"
    }
  }
  
  var icon: Image {
    Image(systemName: iconName)
  }
  
  var category: ActivityCategory {
    switch self {
    case .running, .cycling, .swimming, .briskWalking, .hiking, .jumpRope, .rowing, .elliptical, .hiit:
      return .cardio
      
    case .weightlifting, .freeWeights, .resistanceTraining, .bodyweightTraining, .crossTraining, .coreTraining:
      return .strengthTraining
      
    case .yoga, .pilates, .stretching, .taiChiQiGong:
      return .mobilityAndWellness
      
    case .boxing, .martialArts, .dance:
      return .combatAndExpression
      
    case .walking, .climbing, .activeGardening:
      return .other
    }
  }
}
