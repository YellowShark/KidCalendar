//
//  AppState.swift
//  KidCalendar
//
//  State/

import Foundation
import SwiftUI
import Combine

class AppState: ObservableObject {
    @Published var childProfile: ChildProfile?
    @Published var milestoneEntries: [String: MilestoneEntry] = [:]
    @Published var memories: [MemoryEntry] = []
    
    private let userDefaultsKey = "childProfile"
    private let milestonesKey = "milestoneEntries"
    private let memoriesKey = "memories"
    
    init() {
        loadChildProfile()
        loadMilestoneEntries()
        loadMemories()
    }
    
    func loadChildProfile() {
        if let data = UserDefaults.standard.data(forKey: userDefaultsKey),
           let profile = try? JSONDecoder().decode(ChildProfile.self, from: data) {
            childProfile = profile
        }
    }
    
    func saveChildProfile(_ profile: ChildProfile) {
        childProfile = profile
        if let data = try? JSONEncoder().encode(profile) {
            UserDefaults.standard.set(data, forKey: userDefaultsKey)
        }
    }
    
    func clearChildProfile() {
        childProfile = nil
        UserDefaults.standard.removeObject(forKey: userDefaultsKey)
    }
    
    func loadMilestoneEntries() {
        if let data = UserDefaults.standard.data(forKey: milestonesKey),
           let entries = try? JSONDecoder().decode([String: MilestoneEntry].self, from: data) {
            milestoneEntries = entries
        }
    }
    
    func saveMilestoneEntries() {
        if let data = try? JSONEncoder().encode(milestoneEntries) {
            UserDefaults.standard.set(data, forKey: milestonesKey)
        }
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
    
    func loadMemories() {
        if let data = UserDefaults.standard.data(forKey: memoriesKey),
           let memories = try? JSONDecoder().decode([MemoryEntry].self, from: data) {
            self.memories = memories
        }
    }
    
    func saveMemories() {
        if let data = try? JSONEncoder().encode(memories) {
            UserDefaults.standard.set(data, forKey: memoriesKey)
        }
    }
    
    func addMemory(_ memory: MemoryEntry) {
        objectWillChange.send()
        var updatedMemories = memories.map { $0 }
        updatedMemories.append(memory)
        updatedMemories.sort { $0.date > $1.date }
        memories = updatedMemories
        saveMemories()
    }
    
    func updateMemory(_ updated: MemoryEntry) {
        if let index = memories.firstIndex(where: { $0.id == updated.id }) {
            objectWillChange.send()
            var updatedMemories = memories.map { $0 }
            updatedMemories[index] = updated
            updatedMemories.sort { $0.date > $1.date }
            memories = updatedMemories
            saveMemories()
        }
    }
    
    func deleteMemory(id: UUID) {
        objectWillChange.send()
        memories = memories.filter { $0.id != id }
        saveMemories()
    }
}

