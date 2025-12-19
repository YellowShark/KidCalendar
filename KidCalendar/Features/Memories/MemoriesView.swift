//
//  MemoriesView.swift
//  KidCalendar
//
//  Views/

import SwiftUI

struct MemoriesView: View {
    @EnvironmentObject var container: AppContainer
    @EnvironmentObject var appState: AppState
    @State private var showAddMemory = false
    
    var body: some View {
        MemoriesViewContent(container: container, appState: appState, showAddMemory: $showAddMemory)
    }
}

private struct MemoriesViewContent: View {
    let container: AppContainer
    let appState: AppState
    @Binding var showAddMemory: Bool
    @StateObject private var viewModel: MemoriesViewModel
    
    init(container: AppContainer, appState: AppState, showAddMemory: Binding<Bool>) {
        self.container = container
        self.appState = appState
        self._showAddMemory = showAddMemory
        _viewModel = StateObject(wrappedValue: container.makeMemoriesViewModel())
    }
    
    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isEmpty {
                    ContentUnavailableView {
                        Label(NSLocalizedString("memories.empty.title", comment: ""), systemImage: "photo.on.rectangle")
                    } description: {
                        Text(NSLocalizedString("memories.empty.description", comment: ""))
                    } actions: {
                        Button {
                            showAddMemory = true
                        } label: {
                            Label(NSLocalizedString("memories.add", comment: ""), systemImage: "plus")
                        }
                        .buttonStyle(.borderedProminent)
                    }
                } else {
                    List {
                        ForEach(viewModel.groupedMemories, id: \.sectionTitle) { section in
                            Section(header: Text(section.sectionTitle)) {
                                ForEach(section.items) { memory in
                                    VStack(alignment: .leading, spacing: 6) {
                                        Text(memory.title)
                                            .font(.headline)
                                        
                                        if let text = memory.text {
                                            Text(text)
                                                .font(.subheadline)
                                                .foregroundColor(.secondary)
                                                .fixedSize(horizontal: false, vertical: true)
                                        }
                                    }
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .padding(.vertical, 4)
                                    .contentShape(Rectangle())
                                    .onTapGesture {
                                        viewModel.beginEdit(memory)
                                    }
                                    .swipeActions(edge: .trailing) {
                                        Button(role: .destructive) {
                                            viewModel.delete(id: memory.id)
                                        } label: {
                                            Label(NSLocalizedString("memories.delete", comment: ""), systemImage: "trash")
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle(NSLocalizedString("nav.memories", comment: ""))
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        showAddMemory = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showAddMemory) {
                AddMemoryView(viewModel: viewModel)
            }
            .sheet(item: $viewModel.editingMemory) { memory in
                EditMemoryView(
                    memory: memory,
                    onSave: { title, text, date in
                        viewModel.saveEdit(id: memory.id, title: title, text: text, date: date)
                    },
                    onCancel: {
                        viewModel.editingMemory = nil
                    }
                )
            }
        }
    }
}
