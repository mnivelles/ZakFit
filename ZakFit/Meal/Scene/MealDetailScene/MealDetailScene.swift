//
//  MealDetailScene.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 04/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import PopupView
import SwiftUI

struct MealDetailScene: View {
  @Environment(UserStore.self) private var userStore
  private let id: UUID
  
  init(id: UUID) {
    self.id = id
  }
  
  var body: some View {
    MealDetailSceneInternal(id: id,
                            userStore: userStore)
  }
}

struct MealDetailSceneInternal: View {
  @State private var vm: MealDetailViewModel
  
  init(id: UUID,
       userStore: UserStore) {
    self._vm = State(initialValue: .init(id: id,
                                         userStore: userStore))
  }
  
  var body: some View {
    List {
      if let meal = vm.meal {
        Section {
          MealCell(dateTime: meal.dateTime,
                   category: meal.category,
                   kilocalories: meal.kilocalories,
                   carbohydrates: meal.carbohydrates,
                   fat: meal.fat,
                   proteins: meal.proteins)
        }
      }
      
      Section {
        ForEach(vm.foodItems) { item in
          switch item {
          case .ciqual(let ciqual):
            CiqualFoodItemCell(name: ciqual.name,
                               category: ciqual.category,
                               massInGrams: ciqual.quantityInGrams,
                               kilocalories: ciqual.kilocalories,
                               carbohydrates: ciqual.carbohydrates,
                               fat: ciqual.fat,
                               proteins: ciqual.proteins)
          case .custom(let custom):
            CustomFoodItemCell(name: custom.name,
                               kilocalories: custom.kilocalories,
                               quantity: custom.quantity,
                               quantityUnit: custom.quantityUnit)
          }
        }
      }
    }
    .navigationTitle(titleString)
    .navigationSubtitle(Text(subtitleString))
    .toolbar(.hidden, for: .tabBar)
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
      await vm.fetchMeal()
      await vm.fetchFoodItems()
    }
  }
  
  private var titleString: String {
    guard let meal = vm.meal else {
      return "[no meal]"
    }
    
    return meal.category.name
  }
  
  private var subtitleString: String {
    guard let meal = vm.meal else {
      return "[no meal]"
    }
    
    return meal.dateTime.formatted(.dateTime
      .weekday(.abbreviated)
      .day()
      .month(.abbreviated)
      .year()
      .hour()
      .minute())
  }
}
