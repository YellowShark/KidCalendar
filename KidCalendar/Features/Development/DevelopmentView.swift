//
//  DevelopmentView.swift
//  KidCalendar
//
//  Views/

import SwiftUI

struct DevelopmentView: View {
    @EnvironmentObject var container: AppContainer
    @EnvironmentObject var appState: AppState
    
    var body: some View {
        DevelopmentViewContent(container: container, appState: appState)
    }
}

private struct DevelopmentViewContent: View {
    let container: AppContainer
    let appState: AppState
    @StateObject private var viewModel: DevelopmentViewModel
    
    init(container: AppContainer, appState: AppState) {
        self.container = container
        self.appState = appState
        _viewModel = StateObject(wrappedValue: container.makeDevelopmentViewModel())
    }
    
    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isEmpty {
                    ContentUnavailableView {
                        Label(NSLocalizedString("development.empty.title", comment: ""), systemImage: "chart.line.uptrend.xyaxis")
                    } description: {
                        Text(NSLocalizedString("development.empty.description", comment: ""))
                    }
                } else {
                    List {
                        ForEach(viewModel.periods, id: \.id) { period in
                            let isCurrent = period.id == viewModel.currentPeriodId
                            
                            NavigationLink(destination: PeriodDetailView(period: period)) {
                                HStack(alignment: .top, spacing: 12) {
                                    VStack(alignment: .leading, spacing: 6) {
                                        HStack(spacing: 8) {
                                            Text(period.title)
                                                .font(isCurrent ? .headline.bold() : .headline)
                                            
                                            if isCurrent {
                                                Text(NSLocalizedString("development.current", comment: ""))
                                                    .font(.caption)
                                                    .fontWeight(.medium)
                                                    .foregroundColor(.white)
                                                    .padding(.horizontal, 6)
                                                    .padding(.vertical, 2)
                                                    .background(Color.accentColor)
                                                    .cornerRadius(4)
                                            }
                                        }
                                        
                                        Text(period.summary)
                                            .font(.subheadline)
                                            .foregroundColor(.secondary)
                                            .lineLimit(2)
                                    }
                                    
                                    Spacer()
                                }
                                .padding(.vertical, 4)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
            }
            .navigationTitle(NSLocalizedString("nav.development", comment: ""))
        }
    }
}

