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
        
        dailyMacronutrientGoalsSection
        
        if vm.physicalActivityGoals.isNotEmpty {
          physicalActivityGoalsSection
        }
      }
      .navigationTitle("Objectifs_PLC")
      .toolbar {
        ToolbarItem(placement: .primaryAction) {
          addButton
        }
      }
    }
    .task {
      await vm.fetchUser()
      await vm.fetchDailyCalorieGoal()
      await vm.fetchPhysicalActivityGoals()
      await vm.fetchDailyMacronutrientGoals()
    }
    .fullScreenCover(isPresented: $vm.isCreatePhysicalActivityGoalPresented, onDismiss: {
      Task {
        await vm.fetchPhysicalActivityGoals()
      }
    }) {
      PhysicalActivityGoalFormScene()
    }
    .fullScreenCover(isPresented: $vm.isCreateDailyMacronutrientGoalPresented, onDismiss: {
      Task {
        await vm.fetchDailyMacronutrientGoals()
      }
    }) {
      DailyMacronutrientGoalFormScene()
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
  
  private var addButton: some View {
    Menu("",
         systemImage: AppImage.Icon.add.systemName) {
      Button("Ajouter un objectif calorique_PLC",
             action: vm.openCreateDailyCalorieGoal)
      
      Button("Ajouter un objectif de macronutriment_PLC",
             action: vm.openCreateDailyMacronutrientGoal)
      
      Button("Ajouter un objectif d’activité physique_PLC",
             action: vm.openCreatePhysicalActivityGoal)
    }
  }
  
  @ContentBuilder
  private var dailyCalorieGoalSection: some View {
    if vm.hasUser,
       let kilocalories = vm.getDailyGoalKilocalories() {
      Section {
        DailyCalorieGoalCell(current: vm.getCurrentKilocalories(),
                             target: kilocalories)
          .onTapGesture(perform: vm.openCreateDailyCalorieGoal)
          .swipeActions(edge: .trailing, allowsFullSwipe: true) {
            Button(role: .destructive,
                   action: vm.deleteDailyCalorieGoal) {
              Label("Supprimer",
                    systemImage: AppImage.Icon.delete.systemName)
            }
          }
      }
    }
  }
  
  private var dailyMacronutrientGoalsSection: some View {
    Section {
      ForEach(vm.dailyMacronutrientGoals) { goal in
        DailyMacronutrientGoalCell(goal: goal)
          .swipeActions(edge: .trailing, allowsFullSwipe: true) {
            Button(role: .destructive,
                   action: { vm.deleteDailyMacronutrientGoal(category: goal.category) }) {
              Label("Supprimer",
                    systemImage: AppImage.Icon.delete.systemName)
            }
          }
      }
    }
  }
  
  private var physicalActivityGoalsSection: some View {
    Section {
      ForEach(vm.physicalActivityGoals) { goal in
        PhysicalActivityGoalCell(goal: goal)
          .swipeActions(edge: .trailing, allowsFullSwipe: true) {
            Button(role: .destructive,
                   action: { vm.deletePhysicalActivityGoal(id: goal.id) }) {
              Label("Supprimer",
                    systemImage: AppImage.Icon.delete.systemName)
            }
          }
      }
    } header: {
      Text("Objectifs d’activité physique_PLC")
        .font(Styles.sectionHeaderFont)
    }
    .headerProminence(.increased)
  }
}

fileprivate enum Styles {
  
  static let sectionHeaderFont: Font = .headline
}

#Preview {
  @Previewable @State var userStore = UserStore()
  
  GoalListScene()
    .environment(userStore)
}
