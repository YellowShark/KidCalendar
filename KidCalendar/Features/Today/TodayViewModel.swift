//
//  TodayViewModel.swift
//  KidCalendar
//
//  ViewModels/

import Foundation
import Combine

class TodayViewModel: ObservableObject {
    @Published var ageText: String = ""
    @Published var periodTitle: String?
    @Published var periodSummary: String?
    @Published var currentPeriod: DevelopmentPeriod?
    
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
        guard let profile = appState.childProfile else {
            ageText = ""
            periodTitle = nil
            periodSummary = nil
            currentPeriod = nil
            return
        }
        
        let ageInDays = AgeUtils.ageInDays(from: profile.birthDate)
        ageText = AgeUtils.ageString(from: profile.birthDate)
        
        let period = contentStore.getCurrentPeriod(for: ageInDays)
        currentPeriod = period
        periodTitle = period?.title
        periodSummary = period?.summary
    }
}
