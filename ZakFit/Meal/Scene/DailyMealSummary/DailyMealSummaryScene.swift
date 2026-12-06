//
//  DailyMealSummaryScene.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 02/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import PopupView
import SwiftUI

struct DailyMealSummaryScene: View {
  @Environment(UserStore.self) private var userStore
  
  var body: some View {
    DailyMealSummarySceneInternal(userStore: userStore)
  }
}

struct DailyMealSummarySceneInternal: View {
  @State private var vm: DailyMealSummaryViewModel
  
  init(userStore: UserStore) {
    self._vm = State(initialValue: .init(userStore: userStore))
  }
  
  var body: some View {
    NavigationStack {
      List {
        ForEach(vm.days, id: \.date) { day in
          DayMealCell(date: day.date,
                      mealCount: day.mealCount,
                      kilocalories: day.kilocalories,
                      carbohydrates: day.carbohydrates,
                      fat: day.fat,
                      proteins: day.proteins)
          .onTapGesture {
            vm.openDay(date: day.date)
          }
        }
      }
      .overlay {
        if vm.days.isEmpty {
          emptyView
        }
      }
      .navigationTitle("Bilan quotidien_PLC")
      .toolbar {
        if vm.isLoggedIn {
          ToolbarItem(placement: .primaryAction) {
            Button("",
                   systemImage: AppImage.Icon.addMeal.systemName,
                   action: vm.openMealForm)
          }
        }
      }
      .navigationDestination(item: $vm.targetDate) { date in
        MealDayDetailScene(date: date)
      }
    }
    .fullScreenCover(isPresented: $vm.isMealFormPresented, onDismiss: {
      vm.refetchDays()
    }) {
      MealFormScene()
    }
    .popup(item: $vm.warningMessage) { message in
      Toast.warning(message)
        .padding(.horizontal)
    } customize: {
      $0
        .type(.floater())
        .position(.top)
        .autohideIn(3.2)
        .closeOnTapOutside(true)
    }
    .task {
      await vm.fetchDays()
    }
  }
  
  private var emptyView: some View {
    ContentUnavailableView("Aucune donnée_PLC",
                           systemImage: AppImage.Icon.tabMeal.systemName)
  }
}

#Preview {
  @Previewable @State var userStore = UserStore()
  
  DailyMealSummaryScene()
    .environment(userStore)
}
