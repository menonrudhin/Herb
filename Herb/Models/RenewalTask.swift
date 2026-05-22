//
//  RenewalTask.swift
//  Herb
//
//  Created by Rudhin Menon on 2026-05-21.
//
import Foundation
import SwiftData

@Model
final class RenewalTask {

    var id: UUID
    var title: String
    var renewalDate: Date
    var frequency: Frequency
    var notes: String
    var isCompleted: Bool

    init(
        title: String,
        renewalDate: Date,
        frequency: Frequency,
        notes: String = ""
    ) {
        self.id = UUID()
        self.title = title
        self.renewalDate = renewalDate
        self.frequency = frequency
        self.notes = notes
        self.isCompleted = false
    }
}
