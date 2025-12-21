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
    
    private let childProfileService: ChildProfileService
    
    init(childProfileService: ChildProfileService) {
        self.childProfileService = childProfileService
    }
    
    func saveProfile() {
        let trimmedName = name.trimmingCharacters(in: .whitespacesAndNewlines)
        let profile = ChildProfile(
            name: trimmedName.isEmpty ? nil : trimmedName,
            birthDate: birthDate
        )
        childProfileService.saveChildProfile(profile)
    }
}
