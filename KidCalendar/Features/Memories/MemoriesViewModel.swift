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
    
    var isEmpty: Bool {
        groupedMemories.isEmpty
    }
    
    private let appState: AppState
    private var cancellables = Set<AnyCancellable>()
    
    init(appState: AppState) {
        self.appState = appState
        
        // Observe changes to memories
        appState.$memories
            .receive(on: DispatchQueue.main)
            .sink { [weak self] _ in
                self?.refresh()
            }
            .store(in: &cancellables)
        
        refresh()
    }
    
    func refresh() {
        let calendar = Calendar.current
        let sorted = appState.memories.sorted { $0.date > $1.date }
        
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
        appState.addMemory(memory)
    }
    
    func beginEdit(_ memory: MemoryEntry) {
        editingMemory = memory
    }
    
    func saveEdit(id: UUID, title: String, text: String?, date: Date) {
        let trimmedTitle = title.trimmingCharacters(in: .whitespacesAndNewlines)
        let trimmedText = text?.trimmingCharacters(in: .whitespacesAndNewlines)
        let finalText = trimmedText?.isEmpty == false ? trimmedText : nil
        
        if let existingMemory = appState.memories.first(where: { $0.id == id }) {
            let updated = MemoryEntry(
                id: existingMemory.id,
                date: date,
                title: trimmedTitle,
                text: finalText,
                createdAt: existingMemory.createdAt
            )
            appState.updateMemory(updated)
        }
        editingMemory = nil
    }
    
    func delete(id: UUID) {
        appState.deleteMemory(id: id)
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
