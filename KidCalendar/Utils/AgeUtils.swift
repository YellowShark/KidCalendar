//
//  AgeUtils.swift
//  KidCalendar
//
//  Utils/

import Foundation

struct AgeUtils {
    static func ageInDays(from birthDate: Date, to date: Date = Date()) -> Int {
        let calendar = Calendar.current
        let components = calendar.dateComponents([.day], from: birthDate, to: date)
        return components.day ?? 0
    }
    
    static func ageString(from birthDate: Date, to date: Date = Date()) -> String {
        let calendar = Calendar.current
        let totalDays = ageInDays(from: birthDate, to: date)
        
        if totalDays == 0 {
            return String(format: NSLocalizedString("age.days", comment: ""), 0)
        }
        
        let months = totalDays / 30
        let remainingDays = totalDays % 30
        let weeks = remainingDays / 7
        let days = remainingDays % 7
        
        var parts: [String] = []
        
        if months > 0 {
            parts.append(plural(key: "age.months", value: months))
        }
        
        if weeks > 0 {
            parts.append(plural(key: "age.weeks", value: weeks))
        }
        
        if days > 0 && months == 0 && weeks == 0 {
            parts.append(plural(key: "age.days", value: days))
        }
        
        if parts.isEmpty {
            return plural(key: "age.days", value: totalDays)
        }
        
        return parts.joined(separator: " ")
    }
    
    /// Helper function to get pluralized localized string
    static func plural(key: String, value: Int) -> String {
        // Get format string from Plurals.stringsdict
        let format = NSLocalizedString(key, tableName: "Plurals", bundle: Bundle.main, value: "", comment: "")
        
        // Use NSString.localizedStringWithFormat for proper .stringsdict plural handling
        // This method correctly processes the %d %#@variable@ format and applies plural rules
        return NSString.localizedStringWithFormat(format as NSString, value) as String
    }
}

