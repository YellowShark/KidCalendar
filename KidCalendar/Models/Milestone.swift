//
//  Milestone.swift
//  KidCalendar
//
//  Models/

import Foundation

struct Milestone: Codable, Identifiable {
    let id: String
    let title: String
    let subtitle: String?
    let periodId: String
    let order: Int
}

struct DayRange: Codable {
    let min: Int
    let max: Int
}

enum MilestoneStatus: String, Codable {
    case notStarted = "not_started"
    case inProgress = "in_progress"
    case completed = "completed"
}

struct MilestoneEntry: Codable {
    let milestoneId: String
    var status: MilestoneStatus
    var completedDate: Date?
    var notes: String?
    
    init(milestoneId: String, status: MilestoneStatus = .notStarted, completedDate: Date? = nil, notes: String? = nil) {
        self.milestoneId = milestoneId
        self.status = status
        self.completedDate = completedDate
        self.notes = notes
    }
}

