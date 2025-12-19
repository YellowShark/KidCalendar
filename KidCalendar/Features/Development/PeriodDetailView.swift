//
//  PeriodDetailView.swift
//  KidCalendar
//
//  Views/

import SwiftUI

struct PeriodDetailView: View {
    let period: DevelopmentPeriod
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                VStack(alignment: .leading, spacing: 8) {
                    Text(period.title)
                        .font(.title)
                        .fontWeight(.bold)
                    
                    Text(period.summary)
                        .font(.body)
                        .foregroundColor(.secondary)
                }
                .padding(.horizontal)
                .padding(.top)
                
                ForEach(period.sections, id: \.title) { section in
                    VStack(alignment: .leading, spacing: 12) {
                        Text(section.title)
                            .font(.headline)
                            .padding(.horizontal)
                        
                        CardView {
                            VStack(alignment: .leading, spacing: 8) {
                                ForEach(section.bullets, id: \.self) { bullet in
                                    HStack(alignment: .top, spacing: 8) {
                                        Text("•")
                                            .font(.body)
                                        Text(bullet)
                                            .font(.body)
                                    }
                                }
                            }
                        }
                        .padding(.horizontal)
                    }
                }
            }
            .padding(.bottom)
        }
        .navigationTitle(period.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}

