//
//  WorkoutListScene.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 26/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import PopupView
import SwiftUI

struct WorkoutListScene: View {
  @Environment(UserStore.self) private var userStore
  
  var body: some View {
    WorkoutListSceneInternal(userStore: userStore)
  }
}

fileprivate struct WorkoutListSceneInternal: View {
  @State private var vm: WorkoutListViewModel
  
  init(userStore: UserStore) {
    self._vm = State(initialValue: .init(userStore: userStore))
  }
  
  var body: some View {
    NavigationStack {
      ZStack {
        mainView
          .overlay {
            if vm.workouts.isEmpty {
              emptyView
            }
          }
      }
      .navigationTitle("Activités_PLC")
      .toolbar {
        if vm.isLoggedIn {
          ToolbarItem(placement: .topBarLeading) {
            Button("",
                   systemImage: AppImage.Icon.filter.systemName,
                   action: vm.openFilter)
            .badge(vm.filter.totalActiveFilters)
          }
          
          ToolbarItem(placement: .primaryAction) {
            Button("",
                   systemImage: AppImage.Icon.addWorkout.systemName,
                   action: vm.openCreateWorkout)
          }
        }
      }
      .sheet(isPresented: $vm.isFilterPresented) {
        WorkoutFilterPicker(filter: vm.filter) { filter in
          vm.refetchWorkouts(filter: filter)
          vm.isFilterPresented = false
        }
        .presentationDragIndicator(.visible)
      }
      .fullScreenCover(isPresented: $vm.isCreateWorkoutPresented, onDismiss: {
        vm.refetchWorkouts()
      }) {
        WorkoutFormScene()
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
        await vm.fetchWorkouts()
      }
    }
  }
  
  @ContentBuilder
  private var mainView: some View {
    switch vm.filter.sort {
    case nil:
      WorkoutDateTimeList(workouts: vm.workouts)
        .background(Styles.background)
    case .dateTimeAscending, .dateTimeDescending:
      WorkoutDateTimeList(workouts: vm.workouts)
        .background(Styles.background)
    case .durationAscending, .durationDescending:
      WorkoutDurationList(workouts: vm.workouts)
    case .physicalActivity:
      WorkoutPhysicalActivityList(workouts: vm.workouts)
    }
  }
  
  private var emptyView: some View {
    ContentUnavailableView("Aucune activité_PLC",
                           systemImage: AppImage.Icon.tabWorkout.systemName)
  }
}

fileprivate enum Styles {
  
  static let background: Color = Color(uiColor: .systemGroupedBackground)
}

#Preview {
  @Previewable @State var userStore: UserStore = .init()
  
  WorkoutListScene()
    .environment(userStore)
}

extension WorkoutListScene {
  enum Sort: String, CaseIterable, Identifiable {
    case dateTimeAscending = "date_time_ascending"
    case dateTimeDescending = "date_time_descending"
    case physicalActivity = "physical_activity"
    case durationAscending = "duration_ascending"
    case durationDescending = "duration_descending"
    
    var id: String {
      rawValue
    }
    
    var name: String {
      rawValue.capitalized.split(separator: "_").joined(separator: " ") + "_PLC"
    }
  }
}

extension WorkoutListScene {
  struct Filter {
    let sort: Sort?
    let physicalActivity: PhysicalActivity?
    let minimumDurationInMinutes: UInt16?
    let fromDateTime: Date?
    let toDateTime: Date?
    
    init(
      sort: Sort? = nil,
      physicalActivity: PhysicalActivity? = nil,
      minimumDurationInMinutes: UInt16? = nil,
      fromDateTime: Date? = nil,
      toDateTime: Date? = nil
    ) {
      self.sort = sort
      self.physicalActivity = physicalActivity
      self.minimumDurationInMinutes = minimumDurationInMinutes
      self.fromDateTime = fromDateTime
      self.toDateTime = toDateTime
    }
    
    var totalActiveFilters: Int {
      var sum = 0
      
      if sort != nil {
        sum += 1
      }
      
      if physicalActivity != nil {
        sum += 1
      }
      
      if minimumDurationInMinutes != nil {
        sum += 1
      }
      
      if fromDateTime != nil {
        sum += 1
      }
      
      if toDateTime != nil {
        sum += 1
      }
      
      return sum
    }
  }
}
