//
//  OnboardingViewModel.swift
//  KidCalendar
//
//  ViewModels/

import Foundation
import Combine

class OnboardingViewModel: ObservableObject {
    @Published var name: String = ""
    @Published var birthDate: Date = Date()
    @Published var showDatePicker: Bool = false
    
    private let appState: AppState
    
    init(appState: AppState) {
        self.appState = appState
    }
    
    func saveProfile() {
        let trimmedName = name.trimmingCharacters(in: .whitespacesAndNewlines)
        let profile = ChildProfile(
            name: trimmedName.isEmpty ? nil : trimmedName,
            birthDate: birthDate
        )
        appState.saveChildProfile(profile)
    }
}
