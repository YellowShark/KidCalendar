//
//  DevelopmentPeriod.swift
//  KidCalendar
//
//  Models/

import Foundation

struct DevelopmentPeriod: Codable {
    let id: String
    let title: String
    let summary: String
    let startDay: Int
    let endDay: Int
    let sections: [PeriodSection]
}

struct PeriodSection: Codable {
    let title: String
    let bullets: [String]
}

