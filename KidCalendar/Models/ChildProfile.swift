//
//  ChildProfile.swift
//  KidCalendar
//
//  Models/

import Foundation

struct ChildProfile: Codable, Identifiable {
    let id: UUID
    var name: String?
    var birthDate: Date
    var isPremature: Bool
    let createdAt: Date

    init(name: String? = nil, birthDate: Date, isPremature: Bool = false) {
        self.id = UUID()
        self.name = name
        self.birthDate = birthDate
        self.isPremature = isPremature
        self.createdAt = Date()
    }
}


