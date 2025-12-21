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
    @Published var milestoneEntries: [String: MilestoneEntry] = [:]
    
    private let periodId: String?
    private let childProfileService: ChildProfileService
    private let contentStore: ContentStore
    private var cancellables = Set<AnyCancellable>()
    
    private let milestonesKey = "milestoneEntries"
    
    init(periodId: String? = nil, childProfileService: ChildProfileService, contentStore: ContentStore) {
        self.periodId = periodId
        self.childProfileService = childProfileService
        self.contentStore = contentStore
        
        loadMilestoneEntries()
        
        // Observe changes to childProfile
        childProfileService.$childProfile
            .sink { [weak self] _ in
                self?.refresh()
            }
            .store(in: &cancellables)
        
        refresh()
    }
    
    func refresh() {
        let targetPeriodId: String
        if let periodId = periodId {
            targetPeriodId = periodId
        } else if let profile = childProfileService.childProfile {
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
        return milestoneEntries[milestoneId]?.status ?? .notStarted
    }
    
    func setStatus(_ status: MilestoneStatus, for milestoneId: String) {
        if var entry = milestoneEntries[milestoneId] {
            entry.status = status
            entry.completedDate = (status == .completed) ? Date() : nil
            milestoneEntries[milestoneId] = entry
        } else {
            var entry = MilestoneEntry(milestoneId: milestoneId, status: status)
            entry.completedDate = (status == .completed) ? Date() : nil
            milestoneEntries[milestoneId] = entry
        }
        saveMilestoneEntries()
    }
    
    private func loadMilestoneEntries() {
        if let data = UserDefaults.standard.data(forKey: milestonesKey),
           let entries = try? JSONDecoder().decode([String: MilestoneEntry].self, from: data) {
            milestoneEntries = entries
        }
    }
    
    private func saveMilestoneEntries() {
        if let data = try? JSONEncoder().encode(milestoneEntries) {
            UserDefaults.standard.set(data, forKey: milestonesKey)
        }
    }
}
