//
//  GoalListScene.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 05/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import PopupView
import SwiftUI

struct GoalListScene: View {
  @Environment(UserStore.self) private var userStore
  
  var body: some View {
    GoalListSceneInternal(userStore: userStore)
  }
}

fileprivate struct GoalListSceneInternal: View {
  @State private var vm: GoalListViewModel
  
  init(userStore: UserStore) {
    self._vm = State(initialValue: .init(userStore: userStore))
  }
  
  var body: some View {
    NavigationStack {
      List {
        dailyCalorieGoalSection
      }
      .navigationTitle("Objectifs_PLC")
    }
    .task {
      await vm.fetchUser()
      await vm.fetchDailyCalorieGoal()
    }
    .fullScreenCover(isPresented: $vm.isCreateDailyCalorieGoalPresented, onDismiss: {
      Task {
        await vm.fetchDailyCalorieGoal()
      }
    }) {
      DailyCalorieGoalFormScene(goal: vm.dailyCalorieGoal)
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
  }
  
  @ContentBuilder
  private var dailyCalorieGoalSection: some View {
    if vm.hasUser,
       let kilocalories = vm.getDailyGoalKilocalories() {
      Section {
        DailyCalorieGoalCell(kilocalories: kilocalories)
          .onTapGesture(perform: vm.openCreateDailyCalorieGoal)
          .swipeActions(edge: .trailing, allowsFullSwipe: true) {
            Button(role: .destructive,
                   action: vm.deleteDailyCalorieGoal) {
              Label("Supprimer",
                    systemImage: AppImage.Icon.delete.systemName)
            }
          }
      }
    } else if vm.hasUser {
      Button("Ajouter un objectif calorique_PLC",
             action: vm.openCreateDailyCalorieGoal)
      .buttonStyle(.glass)
      .buttonSizing(.flexible)
      .controlSize(.large)
      .listRowInsets(EdgeInsets())
      .listRowBackground(Color.clear)
    } else {
      Text("Erreur : une erreur s'est produite lors de la récupération de l'objectif de calorie quotidien.")
    }
  }
}

#Preview {
  @Previewable @State var userStore = UserStore()
  
  GoalListScene()
    .environment(userStore)
}
