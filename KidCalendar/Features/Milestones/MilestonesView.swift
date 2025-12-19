//
//  MilestonesView.swift
//  KidCalendar
//
//  Views/

import SwiftUI

struct MilestonesView: View {
    @EnvironmentObject var container: AppContainer
    @EnvironmentObject var appState: AppState
    let periodId: String?
    
    init(periodId: String? = nil) {
        self.periodId = periodId
    }
    
    var body: some View {
        MilestonesViewContent(periodId: periodId, container: container, appState: appState)
    }
}

private struct MilestonesViewContent: View {
    let periodId: String?
    let container: AppContainer
    let appState: AppState
    @StateObject private var viewModel: MilestonesViewModel
    
    init(periodId: String?, container: AppContainer, appState: AppState) {
        self.periodId = periodId
        self.container = container
        self.appState = appState
        _viewModel = StateObject(wrappedValue: container.makeMilestonesViewModel(periodId: periodId))
    }
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(viewModel.milestones, id: \.id) { milestone in
                    Button {
                        viewModel.selectedMilestone = milestone
                    } label: {
                        HStack {
                            VStack(alignment: .leading, spacing: 6) {
                                Text(milestone.title)
                                    .font(.headline)
                                    .foregroundColor(.primary)
                                
                                if let subtitle = milestone.subtitle {
                                    Text(subtitle)
                                        .font(.subheadline)
                                        .foregroundColor(.secondary)
                                        .fixedSize(horizontal: false, vertical: true)
                                }
                            }
                            
                            Spacer()
                            
                            Image(systemName: statusIcon(for: viewModel.status(for: milestone.id)))
                                .foregroundColor(statusColor(for: viewModel.status(for: milestone.id)))
                                .font(.title3)
                        }
                        .padding(.vertical, 4)
                    }
                    .buttonStyle(.plain)
                }
            }
            .listStyle(.insetGrouped)
            .navigationTitle(NSLocalizedString("nav.milestones", comment: ""))
            .sheet(item: $viewModel.selectedMilestone) { milestone in
                MilestoneStatusSheet(milestone: milestone, viewModel: viewModel)
            }
        }
    }
    
    private func statusIcon(for status: MilestoneStatus) -> String {
        switch status {
        case .notStarted:
            return "circle"
        case .inProgress:
            return "clock"
        case .completed:
            return "checkmark.circle.fill"
        }
    }
    
    private func statusColor(for status: MilestoneStatus) -> Color {
        switch status {
        case .notStarted:
            return .secondary
        case .inProgress:
            return .blue
        case .completed:
            return .green
        }
    }
}

