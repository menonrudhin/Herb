//
//  AddTaskView.swift
//  Herb
//
//  Created by Rudhin Menon on 2026-05-21.
//

import SwiftUI
import SwiftData

struct AddTaskView: View {

    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var context

    @State private var title = ""
    @State private var date = Date()
    @State private var frequency: Frequency = .yearly
    @State private var notes = ""

    var body: some View {

        NavigationStack {

            Form {

                Section("Task") {

                    TextField("Title", text: $title)

                    DatePicker(
                        "Renewal Date",
                        selection: $date,
                        displayedComponents: .date
                    )

                    Picker("Frequency", selection: $frequency) {

                        ForEach(Frequency.allCases, id: \.self) {
                            Text($0.rawValue)
                        }
                    }

                    TextField("Notes", text: $notes)
                }
            }
            .navigationTitle("New Renewal")
            .toolbar {

                ToolbarItem(placement: .confirmationAction) {

                    Button("Save") {

                        let task = RenewalTask(
                            title: title,
                            renewalDate: date,
                            frequency: frequency,
                            notes: notes
                        )

                        context.insert(task)

                        NotificationService.shared.scheduleNotification(for: task)

                        dismiss()
                    }
                }
            }
        }
    }
}
