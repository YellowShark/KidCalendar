//
//  ChildProfileService.swift
//  KidCalendar
//
//  Core/Services/

import Foundation
import Combine

class ChildProfileService: ObservableObject {
    @Published var childProfile: ChildProfile?
    
    private let userDefaultsKey = "childProfile"
    
    init() {
        loadChildProfile()
    }
    
    func loadChildProfile() {
        if let data = UserDefaults.standard.data(forKey: userDefaultsKey),
           let profile = try? JSONDecoder().decode(ChildProfile.self, from: data) {
            childProfile = profile
        }
    }
    
    func saveChildProfile(_ profile: ChildProfile) {
        childProfile = profile
        if let data = try? JSONEncoder().encode(profile) {
            UserDefaults.standard.set(data, forKey: userDefaultsKey)
        }
    }
    
    func clearChildProfile() {
        childProfile = nil
        UserDefaults.standard.removeObject(forKey: userDefaultsKey)
    }
}

