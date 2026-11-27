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
      return "Cardio_PLC"
    case .strengthTraining:
      return "Musculation_PLC"
    case .mobilityAndWellness:
      return "Mobilité & Bien-être_PLC"
    case .combatAndExpression:
      return "Sports de combat & Expression_PLC"
    case .other:
      return "Autre_PLC"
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
      return "Course à pied_PLC"
    case .cycling:
      return "Vélo_PLC"
    case .swimming:
      return "Natation_PLC"
    case .briskWalking:
      return "Marche rapide_PLC"
    case .hiking:
      return "Randonnée_PLC"
    case .jumpRope:
      return "Corde à sauter_PLC"
    case .rowing:
      return "Rameur_PLC"
    case .elliptical:
      return "Elliptique_PLC"
    case .hiit:
      return "HIIT_PLC"
      
      // Strength Training
    case .weightlifting:
      return "Haltérophilie_PLC"
    case .freeWeights:
      return "Musculation libre (haltères, barres, kettlebells)_PLC"
    case .resistanceTraining:
      return "Exercices de résistance (élastiques, machines)_PLC"
    case .bodyweightTraining:
      return "Entraînement au poids du corps (pompes, tractions, squats)_PLC"
    case .crossTraining:
      return "Cross-training / CrossFit_PLC"
    case .coreTraining:
      return "Gainage_PLC"
      
      // Mobility & Wellness
    case .yoga:
      return "Yoga_PLC"
    case .pilates:
      return "Pilates_PLC"
    case .stretching:
      return "Étirements_PLC"
    case .taiChiQiGong:
      return "Tai-chi / Qi Gong_PLC"
      
      // Combat & Expression
    case .boxing:
      return "Boxe_PLC"
    case .martialArts:
      return "Arts martiaux_PLC"
    case .dance:
      return "Danse_PLC"
      
      // Other
    case .walking:
      return "Marche (promenade, balade quotidienne)_PLC"
    case .climbing:
      return "Escalade_PLC"
    case .activeGardening:
      return "Jardinage actif_PLC"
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
