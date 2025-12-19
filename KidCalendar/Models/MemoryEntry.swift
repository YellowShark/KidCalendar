//
//  MemoryEntry.swift
//  KidCalendar
//
//  Models/

import Foundation

struct MemoryEntry: Codable, Identifiable {
    let id: UUID
    let date: Date
    let title: String
    let text: String?
    let createdAt: Date
    
    init(id: UUID = UUID(), date: Date, title: String, text: String? = nil, createdAt: Date = Date()) {
        self.id = id
        self.date = date
        self.title = title
        self.text = text
        self.createdAt = createdAt
    }
}

