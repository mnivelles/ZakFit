//
//  MealFormScene.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 30/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import PopupView
import SwiftUI

struct MealFormScene: View {
  @Environment(UserStore.self) private var userStore
  @Environment(\.dismiss) private var dismiss
  
  var body: some View {
    MealFormSceneInternal(userStore: userStore,
                          close: { dismiss() })
  }
}

struct MealFormSceneInternal: View {
  @State private var vm: MealFormViewModel
  
  init(userStore: UserStore,
       close: @escaping () -> Void) {
    self._vm = State(initialValue: .init(userStore: userStore,
                                         close: close))
  }
  
  var body: some View {
    NavigationStack {
      VStack {
        Form {
          categorySection
          
          dateTimeSection
          
          if vm.foodItems.isNotEmpty {
            mealSummarySection
          }
          
          foodItemsSection
        }
      }
      .scrollBounceBehavior(.basedOnSize)
      .navigationTitle("Nouveau repas_PLC")
      .toolbarTitleDisplayMode(.inline)
      .toolbar {
        ToolbarItem(placement: .cancellationAction) {
          Button(role: .cancel, action: vm.closeForm)
            .disabled(vm.isLoading)
        }
        
        ToolbarItem(placement: .confirmationAction) {
          Button(role: .confirm, action: vm.createMeal)
            .disabled(vm.isLoading)
        }
      }
      .sheet(isPresented: $vm.isSearchFoodPresented) {
        FoodItemSearchScene(onAddCiqualFood: vm.addCiqualFood,
                            onAddCustomFood: vm.addCustomFood)
        .presentationDragIndicator(.visible)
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
  
  private var categorySection: some View {
    Section {
      Picker("Type de repas_PLC",
             selection: $vm.category) {
        ForEach(Meal.Category.allCases) { category in
          Text(category.name)
            .tag(category)
        }
      }
    }
  }
  
  private var dateTimeSection: some View {
    Section {
      DatePicker("Date",
                 selection: $vm.dateTime,
                 in: Constraints.Meal.DateTime.range)
    }
  }
  
  private var mealSummarySection: some View {
    Section {
      FormNutritionSummaryCell(kilocalories: vm.totalKilocalories,
                  carbohydrates: vm.totalCarbohydrates,
                  fat: vm.totalFat,
                  proteins: vm.totalProteins)
    }
  }
  
  private var foodItemsSection: some View {
    Section {
      ForEach($vm.foodItems) { $foodItem in
        FoodItemView(selection: $foodItem)
      }
      .onDelete(perform: vm.removeFoodItems)
      
      Button("Ajouter un aliment_PLC",
             action: vm.showSearchFoodItem)
    } header: {
      if vm.foodItems.isNotEmpty {
        EditButton()
          .frame(maxWidth: .infinity, alignment: .trailing)
      }
    } footer: {
      if vm.foodItems.isNotEmpty {
        Text("Glisser pour supprimer")
      }
    }
  }
}

fileprivate struct FoodItemView: View {
  @Binding var selection: MealFormViewModel.FoodItem
  
  var body: some View {
    if case .ciqual(let item) = selection {
      CiqualFoodItemView(selection: binding(for: item))
    } else if case .custom(let item) = selection {
      CustomFoodItemView(selection: binding(for: item))
    }
  }
  
  private func binding(for item: MealFormViewModel.CiqualFoodItem) -> Binding<MealFormViewModel.CiqualFoodItem> {
    Binding(
      get: {
        guard case .ciqual(let value) = selection else {
          return item
        }
        return value
      },
      set: {
        selection = .ciqual($0)
      }
    )
  }
  
  private func binding(for item: MealFormViewModel.CustomFoodItem) -> Binding<MealFormViewModel.CustomFoodItem> {
    Binding(
      get: {
        guard case .custom(let value) = selection else {
          return item
        }
        return value
      },
      set: {
        selection = .custom($0)
      }
    )
  }
}

fileprivate struct CiqualFoodItemView: View {
  @Binding var selection: MealFormViewModel.CiqualFoodItem
  
  var body: some View {
    VStack(alignment: .leading,
           spacing: Styles.cellVerticalSpacing) {
      HStack(alignment: .center,
             spacing: .zero) {
        VStack(alignment: .leading,
               spacing: .zero) {
          Text(selection.name)
            .font(Styles.cellTitleFont)
            .foregroundStyle(Styles.cellTitleColor)
          
          Text(selection.category)
            .font(Styles.cellSubtitleFont)
            .foregroundStyle(Styles.cellSubtitleColor)
        }
        
        Spacer(minLength: Styles.cellHorizontalSpacing)
        
        Text(massString)
          .font(Styles.cellValueFont)
          .foregroundStyle(Styles.cellValueEditableColor)
      }
      
      HStack(alignment: .center,
             spacing: .zero) {
        Text(kilocaloriesString)
          .font(Styles.cellValueFont)
          .foregroundStyle(Styles.cellValueNotEditableColor)
        
        Spacer(minLength: Styles.cellHorizontalSpacing)
        
        Stepper("",
                value: $selection.quantityInGrams,
                in: Constraints.Meal.Food.QuantityInGrams.range,
                step: Constraints.Meal.Food.QuantityInGrams.step)
      }
    }
  }
  
  private var massString: String {
    let grams = Measurement(value: Double(selection.quantityInGrams),
                            unit: UnitMass.grams)
    
    if selection.quantityInGrams >= 1_000 {
      let kg = grams.converted(to: .kilograms)
      
      return kg.formatted(.measurement(width: .abbreviated,
                                       usage: .asProvided,
                                       numberFormatStyle: .number.precision(.fractionLength(3))))
    }
    
    return grams.formatted(.measurement(width: .abbreviated,
                                        usage: .general))
  }
  
  private var kilocaloriesString: String {
    guard let kcalPer100g = selection.kilocaloriesPer100g else {
      return "Non disponible_PLC"
    }
    
    let value: Double = NutritionUtils.getKilocalories(quantityInGrams: Double(selection.quantityInGrams),
                                                      kcalPer100g: kcalPer100g)
    let measurement = Measurement(value: value,
                                  unit: UnitEnergy.kilocalories)
    
    return measurement.formatted(.measurement(width: .abbreviated,
                                              usage: .food))
  }
}

fileprivate struct CustomFoodItemView: View {
  @Binding var selection: MealFormViewModel.CustomFoodItem
  
  var body: some View {
    VStack(alignment: .leading,
           spacing: Styles.cellVerticalSpacing) {
      HStack(alignment: .center,
             spacing: .zero) {
        VStack(alignment: .leading,
               spacing: .zero) {
          Text(selection.name)
            .font(Styles.cellTitleFont)
            .foregroundStyle(Styles.cellTitleColor)
          
          Text("Personnalisé_PLC")
            .font(Styles.cellSubtitleFont)
            .foregroundStyle(Styles.cellSubtitleColor)
        }
        
        Spacer(minLength: Styles.cellHorizontalSpacing)
        
        Text(quantityString)
          .font(Styles.cellValueFont)
          .foregroundStyle(Styles.cellValueEditableColor)
      }
      
      HStack(alignment: .center,
             spacing: .zero) {
        Picker("",
               selection: $selection.quantityUnit) {
          ForEach(Meal.QuantityUnit.allCases) {
            Text($0.name)
              .tag($0)
          }
        }
               .pickerStyle(.segmented)
               .fixedSize()
        
        Spacer(minLength: Styles.cellHorizontalSpacing)
        
        quantityStepper
      }
      
      HStack(alignment: .center,
             spacing: .zero) {
        Text(kilocaloriesString)
          .font(Styles.cellValueFont)
          .foregroundStyle(Styles.cellValueEditableColor)
        
        Spacer(minLength: Styles.cellHorizontalSpacing)
        
        Stepper("",
                value: $selection.energyInKilocalories,
                in: Constraints.Meal.Food.EnergyInKilocalories.range,
                step: Constraints.Meal.Food.EnergyInKilocalories.step)
      }
    }
  }
  
  private var quantityStepper: some View {
    switch selection.quantityUnit {
    case .gram:
      Stepper("",
              value: $selection.quantityInGrams,
              in: Constraints.Meal.Food.QuantityInGrams.range,
              step: Constraints.Meal.Food.QuantityInGrams.step)
    case .unit:
      Stepper("",
              value: $selection.quantityInUnit,
              in: Constraints.Meal.Food.QuantityInUnit.range,
              step: Constraints.Meal.Food.QuantityInUnit.step)
    }
  }
  
  private var quantityString: String {
    switch selection.quantityUnit {
    case .gram:
      quantityInGramString
    case .unit:
      quantityInUnitString
    }
  }
  
  private var quantityInUnitString: String {
    "\(selection.quantityInUnit) unité\(selection.quantityInUnit > 1 ? "s" : "")_PLC"
  }
  
  private var quantityInGramString: String {
    let grams = Measurement(value: Double(selection.quantityInGrams),
                            unit: UnitMass.grams)
    
    if selection.quantityInGrams >= 1_000 {
      let kg = grams.converted(to: .kilograms)
      
      return kg.formatted(.measurement(width: .abbreviated,
                                       usage: .asProvided,
                                       numberFormatStyle: .number.precision(.fractionLength(3))))
    }
    
    return grams.formatted(.measurement(width: .abbreviated,
                                        usage: .general))
  }
  
  private var kilocaloriesString: String {
    if selection.energyInKilocalories < 1 {
      return "Non renseigné"
    }
    
    let kilocalories = Measurement(value: Double(selection.energyInKilocalories),
                                   unit: UnitEnergy.kilocalories)
    
    return kilocalories.formatted(.measurement(width: .abbreviated,
                                               usage: .food))
  }
}

fileprivate enum Styles {
  
  static let cellHorizontalSpacing = AppToken.Primitive.spacing2
  static let cellVerticalSpacing = AppToken.Primitive.spacing2
  
  static let cellTitleFont: Font = .system(.headline,
                                           weight: .regular)
  static let cellTitleColor: Color = .primary
  
  static let cellSubtitleFont: Font = .system(.subheadline, weight: .regular)
  static let cellSubtitleColor: Color = .secondary
  
  static let cellValueFont: Font = .system(.body, weight: .regular)
  static let cellValueEditableColor: Color = .primary
  static let cellValueNotEditableColor: Color = .secondary
}


#Preview {
  @Previewable @State var userStore: UserStore = .init()
  
  MealFormScene()
    .environment(userStore)
}
