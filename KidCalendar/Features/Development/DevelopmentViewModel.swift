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
    
    private let childProfileService: ChildProfileService
    private let contentStore: ContentStore
    private var cancellables = Set<AnyCancellable>()
    
    init(childProfileService: ChildProfileService, contentStore: ContentStore) {
        self.childProfileService = childProfileService
        self.contentStore = contentStore
        
        // Observe changes to childProfile
        childProfileService.$childProfile
            .sink { [weak self] _ in
                self?.refresh()
            }
            .store(in: &cancellables)
        
        refresh()
    }
    
    func refresh() {
        periods = contentStore.getPeriods().sorted { $0.startDay < $1.startDay }
        
        if let profile = childProfileService.childProfile {
            let ageInDays = AgeUtils.ageInDays(from: profile.birthDate)
            currentPeriodId = contentStore.getCurrentPeriod(for: ageInDays)?.id
        } else {
            currentPeriodId = nil
        }
    }
}
