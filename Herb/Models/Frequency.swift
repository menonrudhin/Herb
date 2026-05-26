//
//  Frequency.swift
//  Herb
//
//  Created by Rudhin Menon on 2026-05-21.
//
import Foundation

enum Frequency: String, Codable, CaseIterable {
    case oneTime = "One Time"
    case daily = "Daily"
    case weekly = "Weekly"
    case monthly = "Monthly"
    case quarterly = "Quarterly"
    case yearly = "Yearly"
}
