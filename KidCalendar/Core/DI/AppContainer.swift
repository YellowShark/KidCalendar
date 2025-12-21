//
//  AppContainer.swift
//  KidCalendar
//
//  Core/DI/

import Foundation
import SwiftUI
import Combine

final class AppContainer: ObservableObject {
    let contentStore: ContentStore
    let childProfileService: ChildProfileService
    
    init() {
        // Use shared instance for ContentStore (it's a singleton)
        self.contentStore = ContentStore.shared
        // Create single instance of ChildProfileService
        self.childProfileService = ChildProfileService()
    }
    
    // MARK: - ViewModel Factory Methods
    
    func makeTodayViewModel() -> TodayViewModel {
        TodayViewModel(childProfileService: childProfileService, contentStore: contentStore)
    }
    
    func makeDevelopmentViewModel() -> DevelopmentViewModel {
        DevelopmentViewModel(childProfileService: childProfileService, contentStore: contentStore)
    }
    
    func makeMilestonesViewModel(periodId: String? = nil) -> MilestonesViewModel {
        MilestonesViewModel(periodId: periodId, childProfileService: childProfileService, contentStore: contentStore)
    }
    
    func makeMemoriesViewModel() -> MemoriesViewModel {
        MemoriesViewModel()
    }
    
    func makeOnboardingViewModel() -> OnboardingViewModel {
        OnboardingViewModel(childProfileService: childProfileService)
    }
}
