//
//  AppTab.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 27/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//

import SwiftUI

enum AppTab: String, Identifiable, CaseIterable {
  case summary
  case workout
  case meal
  case goal
  case profile
  
  var id: String {
    rawValue
  }
  
  var name: String {
    switch self {
    case .summary:
      "Résumé"
    case .workout:
      "Activités"
    case .meal:
      "Repas"
    case .goal:
      "Objectif"
    case .profile:
      "Profil"
    }
  }

  var iconName: String {
    switch self {
    case .summary:
      AppImage.Icon.tabSummary.systemName
    case .workout:
      AppImage.Icon.tabWorkout.systemName
    case .meal:
      AppImage.Icon.tabMeal.systemName
    case .goal:
      AppImage.Icon.tabGoal.systemName
    case .profile:
      AppImage.Icon.tabProfile.systemName
    }
  }
  
  @ContentBuilder
  var rootView: some View {
    switch self {
    case .summary:
      SummaryScene()
    case .workout:
      WorkoutListScene()
    case .meal:
      DailyMealSummaryScene()
    case .goal:
      GoalListScene()
    case .profile:
      ProfileScene()
    }
  }
}
