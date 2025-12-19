//
//  EditMemoryView.swift
//  KidCalendar
//
//  Features/Memories/

import SwiftUI

struct EditMemoryView: View {
    @Environment(\.dismiss) var dismiss
    let memory: MemoryEntry
    let onSave: (String, String?, Date) -> Void
    let onCancel: () -> Void
    
    @State private var title: String
    @State private var text: String
    @State private var date: Date
    
    init(memory: MemoryEntry, onSave: @escaping (String, String?, Date) -> Void, onCancel: @escaping () -> Void) {
        self.memory = memory
        self.onSave = onSave
        self.onCancel = onCancel
        _title = State(initialValue: memory.title)
        _text = State(initialValue: memory.text ?? "")
        _date = State(initialValue: memory.date)
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField(NSLocalizedString("memories.title", comment: ""), text: $title)
                }
                
                Section {
                    TextField(NSLocalizedString("memories.text.optional", comment: ""), text: $text, axis: .vertical)
                        .lineLimit(3...6)
                }
                
                Section {
                    DatePicker(NSLocalizedString("memories.date", comment: ""), selection: $date, displayedComponents: .date)
                }
            }
            .navigationTitle(NSLocalizedString("memories.edit", comment: ""))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(NSLocalizedString("common.cancel", comment: "")) {
                        onCancel()
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button(NSLocalizedString("common.save", comment: "")) {
                        let trimmedTitle = title.trimmingCharacters(in: .whitespacesAndNewlines)
                        let trimmedText = text.trimmingCharacters(in: .whitespacesAndNewlines)
                        let finalText = trimmedText.isEmpty ? nil : trimmedText
                        onSave(trimmedTitle, finalText, date)
                        dismiss()
                    }
                    .disabled(title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }
        }
    }
}
