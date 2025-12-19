//
//  DevelopmentViewModel.swift
//  KidCalendar
//
//  ViewModels/

import Foundation
import Combine

class DevelopmentViewModel: ObservableObject {
    @Published var periods: [DevelopmentPeriod] = []
    @Published var currentPeriodId: String?
    
    var isEmpty: Bool {
        periods.isEmpty
    }
    
    private let appState: AppState
    private let contentStore: ContentStore
    private var cancellables = Set<AnyCancellable>()
    
    init(appState: AppState, contentStore: ContentStore) {
        self.appState = appState
        self.contentStore = contentStore
        
        // Observe changes to childProfile
        appState.$childProfile
            .sink { [weak self] _ in
                self?.refresh()
            }
            .store(in: &cancellables)
        
        refresh()
    }
    
    func refresh() {
        periods = contentStore.getPeriods().sorted { $0.startDay < $1.startDay }
        
        if let profile = appState.childProfile {
            let ageInDays = AgeUtils.ageInDays(from: profile.birthDate)
            currentPeriodId = contentStore.getCurrentPeriod(for: ageInDays)?.id
        } else {
            currentPeriodId = nil
        }
    }
}
