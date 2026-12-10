//
//  SignUpAdditionalInfos.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 20/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

struct SignUpAdditionalInfos: View {
  @Binding var vm: SignUpViewModel
  
  var body: some View {
    Form {
      genderSection
      
      birthYearSection
      
      massHeightSection
      
      healthGoalSection
    }
  }
  
  private var genderSection: some View {
    Section {
      Picker("Genre_PLC",
             selection: $vm.personGender) {
        ForEach(PersonGender.allCases) { current in
          Text(current.name)
            .tag(current)
        }
      }
    }
  }
  
  private var birthYearSection: some View {
    Section {
      Picker("Année de naissance_PLC",
             selection: $vm.birthYear) {
        ForEach(Constraints.User.BirthYear.range, id: \.self) { current in
          Text("\(current)")
            .tag(current)
        }
      }
    }
  }
  
  private var massHeightSection: some View {
    Section {
      Picker("Masse_PLC",
             selection: $vm.massInKilograms) {
        ForEach(Constraints.User.MassInKilograms.range, id: \.self) { current in
          let measurement = Measurement(value: Double(current), unit: UnitMass.kilograms)
          Text(measurement.formatted(.measurement(width: .narrow, usage: .personWeight)))
            .tag(current)
        }
      }
      
      Picker("Taille_PLC",
             selection: $vm.heightInCentimeters) {
        ForEach(Constraints.User.HeightInCentimeters.range, id: \.self) { current in
          let measurement = Measurement(value: Double(current), unit: UnitLength.centimeters)
          Text(measurement.formatted(.measurement(width: .narrow, usage: .personHeight)))
            .tag(current)
        }
      }
    }
  }
  
  private var healthGoalSection: some View {
    Section {
      Picker("Objectif de santé_PLC",
             selection: $vm.healthGoal) {
        ForEach(HealthGoal.allCases) { current in
          Text(current.name)
            .tag(current)
        }
      }
    }
  }
}

#Preview {
  @Previewable @State var vm: SignUpViewModel = .init(isFullscreen: false,
                                                      close: {},
                                                      onOpenLogIn: {},
                                                      onAuthenticated: { _ in })
  
  SignUpAdditionalInfos(vm: $vm)
}
