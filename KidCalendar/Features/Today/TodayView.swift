//
//  TodayView.swift
//  KidCalendar
//
//  Views/

import SwiftUI

struct TodayView: View {
    @EnvironmentObject var container: AppContainer
    @EnvironmentObject var appState: AppState
    
    var body: some View {
        TodayViewContent(container: container, appState: appState)
    }
}

private struct TodayViewContent: View {
    let container: AppContainer
    let appState: AppState
    @StateObject private var viewModel: TodayViewModel
    
    init(container: AppContainer, appState: AppState) {
        self.container = container
        self.appState = appState
        _viewModel = StateObject(wrappedValue: container.makeTodayViewModel())
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                if appState.childProfile != nil {
                    VStack(alignment: .leading, spacing: 16) {
                        // Age display
                        Text(String(format: NSLocalizedString("today.age", comment: ""), viewModel.ageText))
                            .font(.title2)
                            .fontWeight(.semibold)
                        
                        if let period = viewModel.currentPeriod {
                            // Period info card
                            CardView {
                                VStack(alignment: .leading, spacing: 8) {
                                    if let title = viewModel.periodTitle {
                                        Text(title)
                                            .font(.title3)
                                            .fontWeight(.medium)
                                    }
                                    
                                    if let summary = viewModel.periodSummary {
                                        Text(summary)
                                            .font(.body)
                                            .foregroundColor(.secondary)
                                    }
                                }
                            }
                            
                            // Navigation buttons
                            VStack(spacing: 12) {
                                NavigationLink(destination: PeriodDetailView(period: period)) {
                                    HStack {
                                        Text(NSLocalizedString("today.details", comment: ""))
                                            .font(.body)
                                            .fontWeight(.medium)
                                        Spacer()
                                        Image(systemName: "chevron.right")
                                            .font(.caption)
                                            .foregroundColor(.secondary)
                                    }
                                    .frame(maxWidth: .infinity)
                                    .contentShape(Rectangle())
                                }
                                .buttonStyle(.plain)
                                .padding()
                                .background(Color(.systemGray6))
                                .cornerRadius(12)
                                
                                NavigationLink(destination: MilestonesView(periodId: period.id)) {
                                    HStack {
                                        Text(NSLocalizedString("today.period.milestones", comment: ""))
                                            .font(.body)
                                            .fontWeight(.medium)
                                        Spacer()
                                        Image(systemName: "chevron.right")
                                            .font(.caption)
                                            .foregroundColor(.secondary)
                                    }
                                    .frame(maxWidth: .infinity)
                                    .contentShape(Rectangle())
                                }
                                .buttonStyle(.plain)
                                .padding()
                                .background(Color(.systemGray6))
                                .cornerRadius(12)
                            }
                        } else {
                            Text(NSLocalizedString("today.period.unavailable", comment: ""))
                                .font(.body)
                                .foregroundColor(.secondary)
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                } else {
                    Text(NSLocalizedString("today.profile.not.created", comment: ""))
                        .foregroundColor(.secondary)
                }
                
                Spacer()
            }
            .navigationTitle(NSLocalizedString("nav.today", comment: ""))
        }
    }
}

