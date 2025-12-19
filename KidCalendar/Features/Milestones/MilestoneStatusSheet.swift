//
//  MilestoneStatusSheet.swift
//  KidCalendar
//
//  Views/

import SwiftUI

struct MilestoneStatusSheet: View {
    @Environment(\.dismiss) var dismiss
    let milestone: Milestone
    let viewModel: MilestonesViewModel
    
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    StatusRow(
                        title: NSLocalizedString("milestones.status.not.started", comment: ""),
                        icon: "circle",
                        status: .notStarted,
                        isSelected: viewModel.status(for: milestone.id) == .notStarted
                    ) {
                        viewModel.setStatus(.notStarted, for: milestone.id)
                        dismiss()
                    }
                    
                    StatusRow(
                        title: NSLocalizedString("milestones.status.in.progress", comment: ""),
                        icon: "clock",
                        status: .inProgress,
                        isSelected: viewModel.status(for: milestone.id) == .inProgress
                    ) {
                        viewModel.setStatus(.inProgress, for: milestone.id)
                        dismiss()
                    }
                    
                    StatusRow(
                        title: NSLocalizedString("milestones.status.completed", comment: ""),
                        icon: "checkmark.circle.fill",
                        status: .completed,
                        isSelected: viewModel.status(for: milestone.id) == .completed
                    ) {
                        viewModel.setStatus(.completed, for: milestone.id)
                        dismiss()
                    }
                }
            }
            .navigationTitle(milestone.title)
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

private struct StatusRow: View {
    let title: String
    let icon: String
    let status: MilestoneStatus
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack {
                Image(systemName: icon)
                    .foregroundColor(statusColor(for: status))
                    .frame(width: 24)
                Text(title)
                Spacer()
                if isSelected {
                    Image(systemName: "checkmark")
                        .foregroundColor(.accentColor)
                }
            }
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
