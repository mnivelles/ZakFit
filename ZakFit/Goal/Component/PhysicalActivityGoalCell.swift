//
//  PhysicalActivityGoalCell.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 08/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

struct PhysicalActivityGoalCell: View {
  let goal: PhysicalActivityGoalAPI.PhysicalActivityGoalResponse
  
  var body: some View {
    HStack(alignment: .top,
           spacing: Styles.horizontalSpacing) {
      iconView
      
      VStack(alignment: .leading,
             spacing: Styles.verticalSpacing) {
        Text(titleString)
          .font(Styles.titleFont)
        
        Text(subtitleString)
          .font(Styles.subtitleFont)
        
        ProgressBar(value: 0.72,
                    foregroundColor: categoryColor)
        
        Text(progressString)
          .font(Styles.progressFont)
      }
    }
  }
  
  private var iconView: some View {
    icon
      .resizable()
      .scaledToFit()
      .foregroundStyle(categoryColor)
      .frame(width: Styles.iconSize,
             height: Styles.iconSize,
             alignment: .center)
  }
  
  private var icon: Image {
    switch goal.category {
    case .trainingFrequency:
      AppImage.Icon.goalTrainingFrequency.image
    case .burnedCalories:
      AppImage.Icon.goalBurnedCalories.image
    case .sessionDuration:
      AppImage.Icon.goalSessionDuration.image
    }
  }
  
  private var categoryColor: Color {
    switch goal.category {
    case .trainingFrequency:
        .blue
    case .burnedCalories:
        .orange
    case .sessionDuration:
        .purple
    }
  }
  
  private var titleString: String {
    switch goal.category {
    case .trainingFrequency:
      getTrainingFrequencyTitle()
    case .burnedCalories:
      getBurnedCaloriesTitle()
    case .sessionDuration:
      getSessionDurationTitle()
    }
  }
  
  private func getTrainingFrequencyTitle() -> String {
    switch goal.period {
    case .daily:
      "\(goal.targetValue) entraînement(s) par jour_PLC"
    case .weekly:
      "\(goal.targetValue) entraînement(s) par semaine_PLC"
    case .monthly:
      "\(goal.targetValue) entraînement(s) par mois_PLC"
    default:
      "N/A_PLC"
    }
  }
  
  private func getBurnedCaloriesTitle() -> String {
    let kcal = Measurement(value: Double(goal.targetValue),
                           unit: UnitEnergy.kilocalories)
      .formatted(.measurement(width: .wide,
                              usage: .workout))
    
    switch goal.period {
    case .session:
      return "\(kcal) par séance_PLC"
    case .daily:
      return "\(kcal) par jour_PLC"
    case .weekly:
      return "\(kcal) par semaine_PLC"
    case .monthly:
      return "\(kcal) par mois_PLC"
    }
  }
  
  private func getSessionDurationTitle() -> String {
    let duration = Duration.seconds(Double(goal.targetValue) * 60)
    let durationString = duration.formatted(.units(width: .wide))
    
    switch goal.period {
    case .daily:
      return "\(durationString) par jour_PLC"
    case .weekly:
      return "\(durationString) par semaine_PLC"
    case .monthly:
      return "\(durationString) par mois_PLC"
    default:
      return "N/A_PLC"
    }
  }
  
  private var subtitleString: String {
    if goal.physicalActivities.isEmpty || goal.physicalActivities.count == PhysicalActivity.allCases.count {
      return "Toutes les activités physiques_PLC"
    } else {
      return goal.physicalActivities
        .map(\.name)
        .sorted(by: { $0.localizedCaseInsensitiveCompare($1) == .orderedAscending })
        .formatted(.list(type: .and))
        .lowercased()
        .capitalizingFirstLetter()
    }
  }
  
  private var progressString: String {
    switch goal.category {
    case .trainingFrequency:
      getTrainingFrequencyProgress()
    case .burnedCalories:
      getBurnedCaloriesProgress()
    case .sessionDuration:
      getSessionDurationProgress()
    }
  }
  
  private func getTrainingFrequencyProgress() -> String {
    switch goal.period {
    case .daily:
      "X / \(goal.targetValue.formatted()) aujourd'hui_PLC"
    case .weekly:
      "X / \(goal.targetValue.formatted()) cette semaine_PLC"
    case .monthly:
      "X / \(goal.targetValue.formatted()) ce mois-ci_PLC"
    default:
      "N/A_PLC"
    }
  }
  
  private func getBurnedCaloriesProgress() -> String {
    let current = 77.formatted()
    let total = goal.targetValue.formatted()
    
    switch goal.period {
    case .session:
      return "Dernière séance : \(current) / \(total) kcal_PLC"
    case .daily:
      return "\(current) / \(total) kcal aujourd'hui_PLC"
    case .weekly:
      return "\(current) / \(total) kcal cette semaine_PLC"
    case .monthly:
      return "\(current) / \(total) kcal ce mois-ci_PLC"
    }
  }
  
  private func getSessionDurationProgress() -> String {
    let current = 77.formatted()
    let total = goal.targetValue.formatted()
    
    switch goal.period {
    case .daily:
      return "\(current) / \(total) minutes aujourd'hui_PLC"
    case .weekly:
      return "\(current) / \(total) minutes cette semaine_PLC"
    case .monthly:
      return "\(current) / \(total) minutes ce mois-ci_PLC"
    default:
      return "N/A_PLC"
    }
  }
}

fileprivate enum Styles {
  
  static let horizontalSpacing = AppToken.Primitive.spacing3
  static let verticalSpacing = AppToken.Primitive.spacing2
  
  static let iconSize: Double = 40
  
  static let titleFont: Font = .system(.headline,
                                       weight: .semibold)
  
  static let subtitleFont: Font = .system(.subheadline,
                                          weight: .regular)
  
  static let progressFont: Font = .system(.subheadline,
                                          weight: .regular)
}

#Preview {
  List {
    PhysicalActivityGoalCell(goal: .init(id: UUID(),
                                         category: .trainingFrequency,
                                         physicalActivities: [.cycling, .running, .swimming],
                                         period: .weekly,
                                         targetValue: 3))
    
    PhysicalActivityGoalCell(goal: .init(id: UUID(),
                                         category: .burnedCalories,
                                         physicalActivities: [],
                                         period: .monthly,
                                         targetValue: 10_000))
    
    PhysicalActivityGoalCell(goal: .init(id: UUID(),
                                         category: .sessionDuration,
                                         physicalActivities: [.cycling, .running, .swimming],
                                         period: .daily,
                                         targetValue: 30))
  }
}
