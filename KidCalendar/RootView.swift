//
//  RootView.swift
//  KidCalendar
//
//  Views/

import SwiftUI

struct RootView: View {
    @EnvironmentObject var container: AppContainer
    
    var body: some View {
        Group {
            if container.childProfileService.childProfile != nil {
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
