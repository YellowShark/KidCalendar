//
//  RootView.swift
//  KidCalendar
//
//  Views/

import SwiftUI

struct RootView: View {
    @EnvironmentObject var appState: AppState
    
    var body: some View {
        Group {
            if appState.childProfile != nil {
                MainTabView()
            } else {
                OnboardingFlowView()
            }
        }
    }
}

struct MainTabView: View {
    var body: some View {
        TabView {
            TodayView()
                .tabItem {
                    Label(NSLocalizedString("tab.today", comment: ""), systemImage: "calendar")
                }
            
            DevelopmentView()
                .tabItem {
                    Label(NSLocalizedString("tab.development", comment: ""), systemImage: "chart.line.uptrend.xyaxis")
                }
            
            MilestonesView()
                .tabItem {
                    Label(NSLocalizedString("tab.milestones", comment: ""), systemImage: "star.fill")
                }
            
            MemoriesView()
                .tabItem {
                    Label(NSLocalizedString("tab.memories", comment: ""), systemImage: "photo.fill")
                }
        }
    }
}
