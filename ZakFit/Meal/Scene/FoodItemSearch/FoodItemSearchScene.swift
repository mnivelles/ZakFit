//
//  FoodItemSearchScene.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 30/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import PopupView
import SwiftUI

struct FoodItemSearchScene: View {
  @Environment(UserStore.self) private var userStore
  @Environment(\.dismiss) private var dismiss
  
  private let onAddCiqualFood: (CiqualFoodAPI.FoodResponse) -> Void
  private let onAddCustomFood: (String) -> Void
  
  init(onAddCiqualFood: @escaping (CiqualFoodAPI.FoodResponse) -> Void,
       onAddCustomFood: @escaping (String) -> Void) {
    self.onAddCiqualFood = onAddCiqualFood
    self.onAddCustomFood = onAddCustomFood
  }
  
  var body: some View {
    FoodItemSearchSceneInternal(userStore: userStore,
                                close: { dismiss() },
                                onAddCiqualFood: onAddCiqualFood,
                                onAddCustomFood: onAddCustomFood)
  }
}

fileprivate struct FoodItemSearchSceneInternal: View {
  @State private var vm: FoodItemSearchViewModel
  
  init(userStore: UserStore,
       close: @escaping () -> Void,
       onAddCiqualFood: @escaping (CiqualFoodAPI.FoodResponse) -> Void,
       onAddCustomFood: @escaping (String) -> Void) {
    self._vm = State(initialValue: .init(userStore: userStore,
                                         close: close,
                                         onAddCiqualFood: onAddCiqualFood,
                                         onAddCustomFood: onAddCustomFood))
  }
  
  var body: some View {
    NavigationStack {
      List {
        Section {
          ForEach(vm.foods, id: \.id) { food in
            SearchItemCell(title: food.name,
                           kilocalories: food.kilocaloriesPer100g,
                           action: { vm.addCiqualFood(food) })
          }
        }
        
        if vm.searchText.trimmed.isNotEmpty {
          Section {
            SearchAddCustomItemCell(text: vm.searchText,
                                    action: vm.addCustomFood)
          } footer: {
            Text("Le nom peut faire \(Constraints.Meal.Food.Name.length.upperBound) caractères au maximum_PLC")
          }
        }
      }
      .overlay {
        if vm.isLoading {
          ProgressView()
            .controlSize(.large)
        }
      }
      .popup(item: $vm.warningMessage) { message in
        Toast.warning(message)
          .padding(.horizontal)
      } customize: {
        $0
          .type(.floater())
          .position(.top)
          .autohideIn(4)
          .closeOnTapOutside(true)
      }
      .safeAreaInset(edge: .top) {
        if vm.categories.isNotEmpty {
          SearchCategoryPicker(selection: $vm.category,
                               items: vm.categories)
          .frame(maxWidth: .infinity, alignment: .leading)
          .padding(.horizontal)
        }
      }
      .searchable(text: $vm.searchText,
                  isPresented: $vm.isSearchPresented,
                  placement: .navigationBarDrawer,
                  prompt: Text("Rechercher un aliment_PLC"))
      .toolbar {
        ToolbarItem(placement: .cancellationAction) {
          Button(role: .cancel, action: vm.closeSearch)
        }
      }
    }
    .onChange(of: vm.searchText) {
      vm.fetchFoods()
    }
    .onChange(of: vm.category) {
      vm.fetchFoods()
    }
    .onDisappear {
      vm.cancelSearch()
    }
  }
}

fileprivate struct SearchCategoryPicker: View {
  @Binding var selection: String?
  let items: [String]
  
  var body: some View {
    Menu {
      Picker("Catégorie_PLC",
             selection: $selection) {
        Text("Toutes les catégories_PLC")
          .tag(Optional<String>.none)
        
        ForEach(items, id: \.self) { item in
          Text(item)
            .tag(item)
        }
      }
    } label: {
      HStack {
        if let selection {
          Text(selection)
        } else {
          Text("Toutes les catégories_PLC")
        }
        
        AppImage.Icon.pickerIndicator.image
          .font(Styles.pickerIndicatorFont)
      }
    }
    .buttonStyle(.glass)
  }
}

fileprivate struct SearchItemCell: View {
  let title: String
  let kilocalories: Double?
  let action: () -> Void
  
  init(title: String,
       kilocalories: Double? = nil,
       action: @escaping () -> Void) {
    self.title = title
    self.kilocalories = kilocalories
    self.action = action
  }
  
  var body: some View {
    HStack(alignment: .center,
           spacing: .zero) {
      VStack(alignment: .leading,
             spacing: .zero) {
        Text(title)
          .font(Styles.cellTitleFont)
          .foregroundStyle(Styles.cellTitleColor)
        
        if let kilocalories {
          Text(subtitleString(kilocalories: kilocalories))
            .font(Styles.cellSubtitleFont)
            .foregroundStyle(Styles.cellSubtitleColor)
        }
      }
      
      Spacer(minLength: Styles.cellHorizontalSpacing)
      
      Button(action: action) {
        AppImage.Icon.addSearchFoodItem.image
          .font(Styles.cellAddButtonIconFont)
          .foregroundStyle(Styles.cellAddButtonIconColor)
          .contentShape(.rect)
      }
      .buttonStyle(.plain)
    }
  }
  
  private func subtitleString(kilocalories kc: Double) -> String {
    let measurement = Measurement(value: kc,
                                  unit: UnitEnergy.kilocalories)
    let formatted = measurement.formatted(.measurement(width: .abbreviated,
                                                       usage: .food))
    return "\(formatted) pour 100 g"
  }
}

fileprivate struct SearchAddCustomItemCell: View {
  let text: String
  let action: () -> Void
  
  var body: some View {
    HStack(alignment: .center,
           spacing: .zero) {
      VStack(alignment: .leading,
             spacing: .zero) {
        Text("Créer « \(text.trimmed) »")
          .font(Styles.cellTitleFont)
          .foregroundStyle(Styles.cellTitleColor)
        
        Text("Ajouter un aliment personnalisé")
          .font(Styles.cellSubtitleFont)
          .foregroundStyle(Styles.cellSubtitleColor)
      }
      
      Spacer(minLength: Styles.cellHorizontalSpacing)
      
      Button(action: action) {
        AppImage.Icon.addSearchFoodItem.image
          .font(Styles.cellAddButtonIconFont)
          .foregroundStyle(Styles.cellAddCustomButtonIconColor)
          .contentShape(.rect)
      }
      .buttonStyle(.plain)
    }
  }
}

fileprivate enum Styles {
  
  static let pickerIndicatorFont: Font = .caption
  
  static let cellHorizontalSpacing = AppToken.Primitive.spacing2
  static let cellTitleFont: Font = .system(.headline,
                                           weight: .regular)
  static let cellTitleColor: Color = .primary
  
  static let cellSubtitleFont: Font = .system(.subheadline,
                                              weight: .regular)
  static let cellSubtitleColor: Color = .secondary
  
  static let cellAddButtonIconFont: Font = .system(size: 24)
  static let cellAddButtonIconColor = AppColor.accent
  
  static let cellAddCustomButtonIconColor: Color = .green
}

#Preview {
  @Previewable @State var userStore: UserStore = .init()
  
  FoodItemSearchScene(onAddCiqualFood: { _ in },
                      onAddCustomFood: { _ in   })
    .environment(userStore)
}
