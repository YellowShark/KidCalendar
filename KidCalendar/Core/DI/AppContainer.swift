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
    let appState: AppState
    
    init() {
        // Use shared instance for ContentStore (it's a singleton)
        self.contentStore = ContentStore.shared
        // Create single instance of AppState
        self.appState = AppState()
    }
    
    // MARK: - ViewModel Factory Methods
    
    func makeTodayViewModel() -> TodayViewModel {
        TodayViewModel(appState: appState, contentStore: contentStore)
    }
    
    func makeDevelopmentViewModel() -> DevelopmentViewModel {
        DevelopmentViewModel(appState: appState, contentStore: contentStore)
    }
    
    func makeMilestonesViewModel(periodId: String? = nil) -> MilestonesViewModel {
        MilestonesViewModel(periodId: periodId, appState: appState, contentStore: contentStore)
    }
    
    func makeMemoriesViewModel() -> MemoriesViewModel {
        MemoriesViewModel(appState: appState)
    }
    
    func makeOnboardingViewModel() -> OnboardingViewModel {
        OnboardingViewModel(appState: appState)
    }
}
