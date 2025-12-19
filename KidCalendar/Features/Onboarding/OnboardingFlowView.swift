//
//  OnboardingFlowView.swift
//  KidCalendar
//
//  Views/

import SwiftUI

struct OnboardingFlowView: View {
    @EnvironmentObject var container: AppContainer
    @EnvironmentObject var appState: AppState
    
    var body: some View {
        OnboardingFlowViewContent(container: container, appState: appState)
    }
}

private struct OnboardingFlowViewContent: View {
    let container: AppContainer
    let appState: AppState
    @State private var currentStep: OnboardingStep = .welcome
    @StateObject private var viewModel: OnboardingViewModel
    
    enum OnboardingStep {
        case welcome
        case childInfo
    }
    
    init(container: AppContainer, appState: AppState) {
        self.container = container
        self.appState = appState
        _viewModel = StateObject(wrappedValue: container.makeOnboardingViewModel())
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 0) {
                    if currentStep == .welcome {
                        welcomeStep
                    } else {
                        childInfoStep
                    }
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                if currentStep == .childInfo {
                    ToolbarItem(placement: .navigationBarLeading) {
                        Button {
                            withAnimation {
                                currentStep = .welcome
                            }
                        } label: {
                            HStack(spacing: 4) {
                                Image(systemName: "chevron.left")
                            }
                        }
                    }
                }
            }
        }
    }
    
    // MARK: - Welcome Step
    
    private var welcomeStep: some View {
        VStack(spacing: 32) {
            Spacer()
                .frame(height: 40)
            
            VStack(spacing: 16) {
                Text(NSLocalizedString("onboarding.welcome.title", comment: ""))
                    .font(.system(size: 34, weight: .bold))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
                
                Text(NSLocalizedString("onboarding.welcome.description", comment: ""))
                    .font(.body)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
            }
            
            VStack(alignment: .leading, spacing: 20) {
                benefitRow(icon: "calendar", text: NSLocalizedString("onboarding.benefit.months", comment: ""))
                benefitRow(icon: "checkmark.seal", text: NSLocalizedString("onboarding.benefit.milestones", comment: ""))
                benefitRow(icon: "photo.on.rectangle", text: NSLocalizedString("onboarding.benefit.memories", comment: ""))
            }
            .padding(.horizontal)
            .padding(.top, 40)
            
            Spacer()
                .frame(height: 40)
            
            Button(NSLocalizedString("onboarding.continue", comment: "")) {
                withAnimation {
                    currentStep = .childInfo
                }
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .padding(.horizontal)
            .padding(.bottom, 40)
        }
    }
    
    private func benefitRow(icon: String, text: String) -> some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(.accentColor)
                .frame(width: 32)
            
            Text(text)
                .font(.body)
        }
    }
    
    private func formattedDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.locale = Locale.current
        formatter.dateFormat = "d MMMM yyyy"
        return formatter.string(from: date)
    }
    
    // MARK: - Child Info Step
    
    private var childInfoStep: some View {
        VStack(spacing: 24) {
            VStack(alignment: .leading, spacing: 8) {
                Text(NSLocalizedString("onboarding.child.info.title", comment: ""))
                    .font(.title2)
                    .fontWeight(.bold)
                    .padding(.horizontal)
                    .padding(.top, 20)
                
                Text(NSLocalizedString("onboarding.child.info.description", comment: ""))
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .padding(.horizontal)
            }
            
            Form {
                Section {
                    TextField(NSLocalizedString("onboarding.name.optional", comment: ""), text: $viewModel.name)
                }
                
                Section {
                    Button {
                        viewModel.showDatePicker = true
                    } label: {
                        HStack {
                            Text(NSLocalizedString("onboarding.birth.date", comment: ""))
                            Spacer()
                            Text(formattedDate(viewModel.birthDate))
                                .foregroundColor(.secondary)
                        }
                    }
                }
            }
            .scrollContentBackground(.hidden)
            .frame(height: 200)
            .sheet(isPresented: $viewModel.showDatePicker) {
                NavigationStack {
                    DatePicker(NSLocalizedString("onboarding.birth.date", comment: ""), selection: $viewModel.birthDate, displayedComponents: .date)
                        .datePickerStyle(.graphical)
                        .navigationTitle(NSLocalizedString("onboarding.birth.date", comment: ""))
                        .navigationBarTitleDisplayMode(.inline)
                        .toolbar {
                            ToolbarItem(placement: .confirmationAction) {
                                Button(NSLocalizedString("onboarding.done", comment: "")) {
                                    viewModel.showDatePicker = false
                                }
                            }
                        }
                        .padding()
                }
                .presentationDetents([.medium, .large])
            }
            
            Button(NSLocalizedString("onboarding.start", comment: "")) {
                viewModel.saveProfile()
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .frame(maxWidth: .infinity)
            .padding(.horizontal)
            .padding(.bottom, 40)
        }
    }
}

