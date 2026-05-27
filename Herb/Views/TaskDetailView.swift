//
//  TaskDetailView.swift
//  Herb
//
//  Created by Rudhin Menon on 2026-05-27.
//

import SwiftUI
import SwiftData

struct TaskDetailView: View {

    @Bindable var task: RenewalTask

    var body: some View {

        NavigationStack {

            Form {

                Section("Task") {

                    TextField("Title", text: $task.title)

                    DatePicker(
                        "Renewal Date",
                        selection: $task.renewalDate,
                        displayedComponents: .date
                    )

                    Picker("Frequency", selection: $task.frequency) {

                        ForEach(Frequency.allCases, id: \.self) {
                            Text($0.rawValue)
                        }
                    }

                    TextField("Notes", text: $task.notes, axis: .vertical)
                }
            }
            .scrollContentBackground(.hidden)
            .navigationTitle("Task Details")
            .navigationBarTitleDisplayMode(.inline)
            .onDisappear {
                NotificationService.shared.scheduleNotification(for: task)
            }
        }
        .presentationBackground(.ultraThinMaterial)
        .presentationDragIndicator(.visible)
    }
}
