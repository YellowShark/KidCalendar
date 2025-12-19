//
//  ContentStore.swift
//  KidCalendar
//
//  Store/

import Foundation

class ContentStore {
    static let shared = ContentStore()
    
    private var periods: [DevelopmentPeriod] = []
    private var milestones: [Milestone] = []
    
    private init() {
        loadContent()
    }
    
    func loadContent() {
        periods = loadPeriods()
        milestones = loadMilestones()
    }
    
    private func loadPeriods() -> [DevelopmentPeriod] {
        guard let url = Bundle.main.url(forResource: "periods_0_12", withExtension: "json") else {
            print("Warning: periods_0_12.json not found in bundle")
            return []
        }
        
        do {
            let data = try Data(contentsOf: url)
            let decoder = JSONDecoder()
            let periods = try decoder.decode([DevelopmentPeriod].self, from: data)
            return periods
        } catch {
            print("Error loading periods: \(error)")
            return []
        }
    }
    
    private func loadMilestones() -> [Milestone] {
        guard let url = Bundle.main.url(forResource: "milestones_0_12", withExtension: "json") else {
            print("Warning: milestones_0_12.json not found in bundle")
            return []
        }
        
        do {
            let data = try Data(contentsOf: url)
            let decoder = JSONDecoder()
            let milestones = try decoder.decode([Milestone].self, from: data)
            return milestones
        } catch {
            print("Error loading milestones: \(error)")
            return []
        }
    }
    
    func getPeriods() -> [DevelopmentPeriod] {
        return periods
    }
    
    func getMilestones() -> [Milestone] {
        return milestones
    }
    
    func getCurrentPeriod(for ageInDays: Int) -> DevelopmentPeriod? {
        return periods.first { period in
            ageInDays >= period.startDay && ageInDays <= period.endDay
        }
    }
    
    func getMilestones(for periodId: String) -> [Milestone] {
        return milestones.filter { $0.periodId == periodId }
    }
}

