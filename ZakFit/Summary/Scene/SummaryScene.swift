//
//  SummaryScene.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 10/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

struct SummaryScene: View {
  @Environment(UserStore.self) private var userStore
  
  var body: some View {
    SummarySceneInternal(userStore: userStore)
  }
}

fileprivate struct SummarySceneInternal: View {
  @State private var vm: SummaryViewModel
  
  init(userStore: UserStore) {
    self._vm = State(initialValue: .init(userStore: userStore))
  }
  
  var body: some View {
    NavigationStack {
      ScrollView {
        VStack(alignment: .leading,
               spacing: Styles.verticalSpacing) {
          periodPicker
          
          if vm.period == .week {
            if vm.weeks.isNotEmpty,
               let week = vm.currentWeek {
              weekStatsView(week: week)
            } else {
              emptyWeeksView
            }
          } else if vm.period == .month {
            if vm.months.isNotEmpty,
               let month = vm.currentMonth {
              monthStatsView(month: month)
            } else {
              emptyMonthsView
            }
          }
        }
        .padding(.horizontal)
      }
      .navigationTitle("Résumé")
      .background(Styles.background)
    }
    .task {
      await vm.fetchAll()
    }
  }
  
  private var periodPicker: some View {
    Picker(vm.period.name,
           selection: $vm.period) {
      ForEach(SummaryViewModel.Period.allCases) {
        Text($0.name)
          .tag($0)
      }
    }
           .pickerStyle(.segmented)
  }
  
  private func weekStatsView(week: StatsAPI.WeeklyStatsResponse) -> some View {
    VStack(alignment: .leading,
           spacing: Styles.verticalSpacing) {
      SummaryPeriodNavigator(label: formatDateRange(startDate: week.startDate,
                                                    endDate: week.endDate),
                             onPrevious: vm.selectPreviousWeek,
                             previousDisabled: !vm.canGoToPreviousWeek,
                             onNext: vm.selectNextWeek,
                             nextDisabled: !vm.canGoToNextWeek)
      
      Grid(horizontalSpacing: Styles.statsSpacing,
           verticalSpacing: Styles.statsSpacing) {
        GridRow {
          SummaryHeroCalorieTile(icon: AppImage.Icon.summaryCalorie.image,
                                 value: week.caloriesBurned,
                                 label: "Calories brûlées",
                                 dailyCalories: week.dailyCaloriesBurned,
                                 maxDailyCalories: vm.maxWeekDailyCalories,
                                 labels: DailyCaloriesBarChart.weekdayLabels())
          .gridCellColumns(2)
        }
        
        GridRow {
          SummaryMediumNumberTile(icon: AppImage.Icon.summaryWorkout.image,
                                  value: week.workoutsCount,
                                  label: "Entraînements")
          
          SummaryMediumNumberTile(icon: AppImage.Icon.summaryMeal.image,
                                  value: week.mealsCount,
                                  label: "Repas consommés")
        }
        
        GridRow {
          SummaryLargeCalorieTile(icon: AppImage.Icon.summaryCalorie.image,
                                  value: week.caloriesConsumed,
                                  label: "Calories consommées")
          .gridCellColumns(2)
        }
      }
    }
  }
  
  private var emptyWeeksView: some View {
    ContentUnavailableView("Aucune stats hebdomadaire",
                           systemImage: AppImage.Icon.summaryWeek.systemName)
  }
  
  private func monthStatsView(month: StatsAPI.MonthlyStatsResponse) -> some View {
    VStack(alignment: .leading,
           spacing: Styles.verticalSpacing) {
      SummaryPeriodNavigator(label: formatMonth(date: month.startDate),
                             onPrevious: vm.selectPreviousMonth,
                             previousDisabled: !vm.canGoToPreviousMonth,
                             onNext: vm.selectNextMonth,
                             nextDisabled: !vm.canGoToNextMonth)
      
      Grid(horizontalSpacing: Styles.statsSpacing,
           verticalSpacing: Styles.statsSpacing) {
        GridRow {
          SummaryHeroCalorieTile(icon: AppImage.Icon.summaryCalorie.image,
                                 value: month.caloriesBurned,
                                 label: "Calories brûlées",
                                 dailyCalories: month.dailyCaloriesBurned,
                                 maxDailyCalories: vm.maxMonthDailyCalories,
                                 labels: DailyCaloriesBarChart.monthMilestoneLabels)
          .gridCellColumns(2)
        }
        
        GridRow {
          SummaryMediumNumberTile(icon: AppImage.Icon.summaryWorkout.image,
                                  value: month.workoutsCount,
                                  label: "Entraînements")
          
          SummaryMediumNumberTile(icon: AppImage.Icon.summaryMeal.image,
                                  value: month.mealsCount,
                                  label: "Repas consommés")
        }
        
        GridRow {
          SummaryLargeCalorieTile(icon: AppImage.Icon.summaryCalorie.image,
                                  value: month.caloriesConsumed,
                                  label: "Calories consommées")
          .gridCellColumns(2)
        }
      }
    }
  }
  
  private var emptyMonthsView: some View {
    ContentUnavailableView("Aucune stats mensuel",
                           systemImage: AppImage.Icon.summaryMonth.systemName)
  }
  
  private func formatDateRange(startDate: Date, endDate: Date) -> String {
    let style = Date.IntervalFormatStyle()
      .day()
      .month(.abbreviated)
      .year()
    
    return (startDate..<endDate).formatted(style)
  }
  
  private func formatMonth(date: Date) -> String {
    let style = Date.FormatStyle()
      .month(.wide)
      .year()
    
    return date.formatted(style)
  }
}

fileprivate enum Styles {
  
  static let background: Color = .init(uiColor: .systemGroupedBackground)
  
  static let verticalSpacing = AppToken.Primitive.spacing6
  
  static let statsSpacing = AppToken.Primitive.spacing4
}

#Preview {
  @Previewable @State var userStore: UserStore = .init()
  
  SummaryScene()
    .environment(userStore)
}
