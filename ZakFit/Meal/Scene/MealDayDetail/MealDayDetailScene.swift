//
//  MealDayDetailScene.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 04/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import PopupView
import SwiftUI

struct MealDayDetailScene: View {
  @Environment(UserStore.self) private var userStore
  private let date: Date
  
  init(date: Date) {
    self.date = date
  }
  
  var body: some View {
    MealDayDetailSceneInternal(date: date,
                               userStore: userStore)
  }
}

struct MealDayDetailSceneInternal: View {
  @State private var vm: MealDayDetailViewModel
  
  private let date: Date
  
  init(date: Date,
       userStore: UserStore) {
    self.date = date
    self._vm = State(initialValue: .init(date: date,
                                         userStore: userStore))
  }
  
  var body: some View {
    List {
      if let day = vm.day {
        Section {
          DayMealCell(
            date: day.date,
            mealCount: day.mealCount,
            kilocalories: day.kilocalories,
            carbohydrates: day.carbohydrates,
            fat: day.fat,
            proteins: day.proteins
          )
        }
      }
      
      Section {
        ForEach(vm.meals, id: \.id) { meal in
          MealCell(dateTime: meal.dateTime,
                   category: meal.category,
                   kilocalories: meal.kilocalories,
                   carbohydrates: meal.carbohydrates,
                   fat: meal.fat,
                   proteins: meal.proteins)
          .onTapGesture {
            vm.openMeal(id: meal.id)
          }
        }
      }
    }
    .navigationTitle(titleString)
    .toolbar(.hidden, for: .tabBar)
    .navigationDestination(item: $vm.targetMealID) { id in
      MealDetailScene(id: id)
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
      await vm.fetchDay()
      await vm.fetchMeals()
    }
  }
  
  private var titleString: String {
    date.formatted(.dateTime
      .weekday(.abbreviated)
      .day()
      .month(.abbreviated)
      .year())
  }
}
