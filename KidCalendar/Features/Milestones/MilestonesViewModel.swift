//
//  MilestonesViewModel.swift
//  KidCalendar
//
//  ViewModels/

import Foundation
import Combine

class MilestonesViewModel: ObservableObject {
    @Published var milestones: [Milestone] = []
    @Published var selectedMilestone: Milestone?
    
    private let periodId: String?
    private let appState: AppState
    private let contentStore: ContentStore
    private var cancellables = Set<AnyCancellable>()
    
    init(periodId: String? = nil, appState: AppState, contentStore: ContentStore) {
        self.periodId = periodId
        self.appState = appState
        self.contentStore = contentStore
        
        // Observe changes to childProfile and milestoneEntries
        appState.$childProfile
            .sink { [weak self] _ in
                self?.refresh()
            }
            .store(in: &cancellables)
        
        appState.$milestoneEntries
            .sink { [weak self] _ in
                // Milestone entries changed, but milestones list doesn't need to refresh
                // Only status changes, which is handled via status(for:) method
            }
            .store(in: &cancellables)
        
        refresh()
    }
    
    func refresh() {
        let targetPeriodId: String
        if let periodId = periodId {
            targetPeriodId = periodId
        } else if let profile = appState.childProfile {
            let ageInDays = AgeUtils.ageInDays(from: profile.birthDate)
            if let currentPeriod = contentStore.getCurrentPeriod(for: ageInDays) {
                targetPeriodId = currentPeriod.id
            } else {
                milestones = []
                return
            }
        } else {
            milestones = []
            return
        }
        
        milestones = contentStore.getMilestones(for: targetPeriodId)
            .sorted { $0.order < $1.order }
    }
    
    func status(for milestoneId: String) -> MilestoneStatus {
        return appState.status(for: milestoneId)
    }
    
    func setStatus(_ status: MilestoneStatus, for milestoneId: String) {
        appState.setStatus(status, for: milestoneId)
    }
}
