//
//  AddMemoryView.swift
//  KidCalendar
//
//  Views/

import SwiftUI

struct AddMemoryView: View {
    @Environment(\.dismiss) var dismiss
    let viewModel: MemoriesViewModel
    
    @State private var title: String = ""
    @State private var text: String = ""
    @State private var date: Date = Date()
    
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
            .navigationTitle(NSLocalizedString("memories.new", comment: ""))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(NSLocalizedString("common.cancel", comment: "")) {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button(NSLocalizedString("common.save", comment: "")) {
                        viewModel.addMemory(title: title, text: text.isEmpty ? nil : text, date: date)
                        dismiss()
                    }
                    .disabled(title.isEmpty)
                }
            }
        }
    }
}

