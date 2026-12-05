//
//  DailyCalorieGoalFormScene.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 04/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import PopupView
import SwiftUI

struct DailyCalorieGoalFormScene: View {
  @Environment(UserStore.self) private var userStore
  @Environment(\.dismiss) private var dismiss
  
  private let goal: DailyCalorieGoalAPI.DailyCalorieGoalResponse?
  
  init(goal: DailyCalorieGoalAPI.DailyCalorieGoalResponse? = nil) {
    self.goal = goal
  }
  
  var body: some View {
    DailyCalorieGoalFormSceneInternal(goal: goal,
                                      userStore: userStore,
                                      close: { dismiss() })
  }
}

fileprivate struct DailyCalorieGoalFormSceneInternal: View {
  @State private var vm: DailyCalorieGoalFormViewModel
  
  init(goal: DailyCalorieGoalAPI.DailyCalorieGoalResponse?,
       userStore: UserStore,
       close: @escaping () -> Void) {
    self._vm = State(initialValue: .init(goal: goal,
                                         userStore: userStore,
                                         close: close))
  }
  
  var body: some View {
    NavigationStack {
      VStack {
        Form {
          Picker("",
                 selection: $vm.category) {
            ForEach(DailyCalorieGoal.Category.allCases) { category in
              Text(category.name)
                .tag(category)
            }
          }
                 .pickerStyle(.segmented)
                 .listRowInsets(EdgeInsets())
                 .listRowBackground(Color.clear)
          
          if vm.category == .automatic {
            automaticSubview
          } else if vm.category == .custom {
            customSubview
          }
          
          if true || vm.isExisting {
            Button("Supprimer_PLC",
                   role: .destructive,
                   action: vm.deleteCalorieGoal)
              .buttonStyle(.glass)
              .buttonSizing(.flexible)
              .controlSize(.large)
              .tint(.red)
              .listRowInsets(EdgeInsets())
              .listRowBackground(Color.clear)
          }
        }
      }
      .navigationTitle("Objectif calorique journalier_PLC")
      .toolbarTitleDisplayMode(.inline)
      .toolbar {
        ToolbarItem(placement: .cancellationAction) {
          Button(role: .cancel, action: vm.closeForm)
            .disabled(vm.isLoading)
        }
        
        ToolbarItem(placement: .confirmationAction) {
          Button(role: .confirm, action: vm.createCalorieGoal)
            .disabled(vm.isLoading)
        }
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
  }
  
  private var automaticSubview: some View {
    Group {
      Section {
        Picker("Niveau d'activité physique_PLC",
               selection: $vm.activityLevel) {
          ForEach(PhysicalActivityLevel.allCases) { level in
            Text(level.name)
              .tag(level)
          }
        }
      } footer: {
        Text(vm.activityLevel.description)
      }
      
      Section {
        AutoCalorieGoalCell(kilocalories: vm.autoKilocalories)
      } footer: {
        Text("L’objectif calorique est calculé grâce à vos informations personnelles (âge, genre, taille et masse)_PLC")
          .font(Styles.autoCaloriesFooterFont)
      }
    }
  }
  
  private var customSubview: some View {
    Section {
      CustomCalorieGoalCell(selection: $vm.customKilocalories,
                            range: Constraints.CalorieGoal.EnergyInKilocalories.range,
                            step: Constraints.CalorieGoal.EnergyInKilocalories.step)
    }
  }
}

fileprivate struct AutoCalorieGoalCell: View {
  let kilocalories: UInt16
  
  var body: some View {
    HStack(alignment: .center,
           spacing: .zero) {
      VStack(alignment: .leading,
             spacing: Styles.cellVerticalSpacing) {
        Text("Objectif calorique_PLC")
          .font(Styles.cellTitleFont)
          .foregroundStyle(Styles.cellTitleColor)
        
        Text("Par jour_PLC")
          .font(Styles.cellSubtitleFont)
          .foregroundStyle(Styles.cellSubtitleColor)
      }
      
      Spacer(minLength: Styles.cellHorizontalSpacing)
      
      HStack(alignment: .lastTextBaseline,
             spacing: Styles.caloriesUnitSpacing) {
        Text("\(kilocalories)")
          .font(Styles.caloriesFont)
          .foregroundStyle(Styles.caloriesColor)
        
        Text("kcal_PLC")
          .font(Styles.caloriesUnitFont)
          .foregroundStyle(Styles.caloriesUnitColor)
      }
    }
  }
}

fileprivate struct CustomCalorieGoalCell: View {
  @Binding var selection: UInt16
  let range: ClosedRange<UInt16>
  let step: UInt16.Stride
  
  var body: some View {
    HStack(alignment: .center,
           spacing: .zero) {
      VStack(alignment: .leading,
             spacing: Styles.cellVerticalSpacing) {
        Text("Objectif calorique_PLC")
          .font(Styles.cellTitleFont)
          .foregroundStyle(Styles.cellTitleColor)
        
        HStack(alignment: .lastTextBaseline,
               spacing: Styles.caloriesUnitSpacing) {
          Text("\(selection)")
            .font(Styles.cellCalorieSubtitleFont)
            .foregroundStyle(Styles.cellCalorieSubtitleColor)
          
          Text("kcal par jour_PLC")
            .font(Styles.cellSubtitleFont)
            .foregroundStyle(Styles.cellSubtitleColor)
        }
      }
      
      Spacer(minLength: Styles.cellHorizontalSpacing)
      
      Stepper("",
              value: $selection,
              in: range,
              step: step)
      .labelsHidden()
    }
  }
}

fileprivate enum Styles {
  
  static let cellHorizontalSpacing = AppToken.Primitive.spacing2
  static let cellVerticalSpacing = AppToken.Primitive.spacing1
  
  static let cellTitleFont: Font = .system(.headline,
                                           weight: .semibold)
  static let cellTitleColor: Color = .primary
  
  static let cellSubtitleFont: Font = .system(.subheadline,
                                              weight: .regular)
  static let cellSubtitleColor: Color = .secondary
  
  static let cellCalorieSubtitleFont: Font = .system(.headline,
                                                     design: .rounded,
                                                     weight: .semibold)
  static let cellCalorieSubtitleColor: Color = .primary
  
  static let caloriesUnitSpacing = AppToken.Primitive.spacing1
  static let caloriesFont: Font = .system(.largeTitle,
                                          design: .rounded,
                                          weight: .bold)
  static let caloriesColor: Color = .primary
  static let caloriesUnitFont: Font = .system(.body,
                                              design: .rounded,
                                              weight: .semibold)
  static let caloriesUnitColor: Color = .secondary
  
  static let autoCaloriesFooterFont: Font = .subheadline.weight(.regular)
}

#Preview {
  @Previewable @State var userStore = UserStore()
  
  DailyCalorieGoalFormScene(goal: nil)
    .environment(userStore)
}
