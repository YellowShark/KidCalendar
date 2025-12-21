//
//  MemoriesViewModel.swift
//  KidCalendar
//
//  ViewModels/

import Foundation
import Combine

class MemoriesViewModel: ObservableObject {
    @Published var groupedMemories: [(sectionTitle: String, items: [MemoryEntry])] = []
    @Published var editingMemory: MemoryEntry? = nil
    @Published var memories: [MemoryEntry] = []
    
    var isEmpty: Bool {
        groupedMemories.isEmpty
    }
    
    private let memoriesKey = "memories"
    
    init() {
        loadMemories()
        refresh()
    }
    
    func refresh() {
        let calendar = Calendar.current
        let sorted = memories.sorted { $0.date > $1.date }
        
        let grouped = Dictionary(grouping: sorted) { memory in
            calendar.startOfDay(for: memory.date)
        }
        
        groupedMemories = Array(grouped
            .sorted { $0.key < $1.key }
            .map { (date, memories) in
                (sectionHeader(for: date), memories.sorted { $0.date > $1.date })
            }.reversed())
    }
    
    func addMemory(title: String, text: String?, date: Date) {
        let memory = MemoryEntry(date: date, title: title, text: text)
        objectWillChange.send()
        var updatedMemories = memories.map { $0 }
        updatedMemories.append(memory)
        updatedMemories.sort { $0.date > $1.date }
        memories = updatedMemories
        saveMemories()
    }
    
    func beginEdit(_ memory: MemoryEntry) {
        editingMemory = memory
    }
    
    func saveEdit(id: UUID, title: String, text: String?, date: Date) {
        let trimmedTitle = title.trimmingCharacters(in: .whitespacesAndNewlines)
        let trimmedText = text?.trimmingCharacters(in: .whitespacesAndNewlines)
        let finalText = trimmedText?.isEmpty == false ? trimmedText : nil
        
        if let index = memories.firstIndex(where: { $0.id == id }) {
            objectWillChange.send()
            var updatedMemories = memories.map { $0 }
            let updated = MemoryEntry(
                id: memories[index].id,
                date: date,
                title: trimmedTitle,
                text: finalText,
                createdAt: memories[index].createdAt
            )
            updatedMemories[index] = updated
            updatedMemories.sort { $0.date > $1.date }
            memories = updatedMemories
            saveMemories()
        }
        editingMemory = nil
    }
    
    func delete(id: UUID) {
        objectWillChange.send()
        memories = memories.filter { $0.id != id }
        saveMemories()
    }
    
    private func loadMemories() {
        if let data = UserDefaults.standard.data(forKey: memoriesKey),
           let memories = try? JSONDecoder().decode([MemoryEntry].self, from: data) {
            self.memories = memories
        }
    }
    
    private func saveMemories() {
        if let data = try? JSONEncoder().encode(memories) {
            UserDefaults.standard.set(data, forKey: memoriesKey)
        }
        refresh()
    }
    
    private func sectionHeader(for date: Date) -> String {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())
        let yesterday = calendar.date(byAdding: .day, value: -1, to: today)!
        let dateStart = calendar.startOfDay(for: date)
        
        if dateStart == today {
            return NSLocalizedString("memories.section.today", comment: "")
        } else if dateStart == yesterday {
            return NSLocalizedString("memories.section.yesterday", comment: "")
        } else {
            let formatter = DateFormatter()
            formatter.locale = Locale.current
            formatter.dateFormat = "d MMMM yyyy"
            return formatter.string(from: dateStart)
        }
    }
}
