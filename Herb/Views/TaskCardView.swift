//
//  TaskCardView.swift
//  Herb
//
//  Created by Rudhin Menon on 2026-05-21.
//

import SwiftUI

struct TaskCardView: View {

    let task: RenewalTask

    var body: some View {

        VStack(alignment: .leading, spacing: 8) {

            HStack {

                Text(task.title)
                    .font(.headline)

                Spacer()

                Circle()
                    .fill(statusColor)
                    .frame(width: 10, height: 10)
            }

            Text(task.renewalDate.formatted(date: .abbreviated, time: .omitted))
                .foregroundColor(.secondary)

            Text(task.frequency.rawValue)
                .font(.caption)
                .padding(6)
                .background(Color.accentColor.opacity(0.15))
                .cornerRadius(8)
        }
        .padding()
        .background(Color(.secondarySystemBackground))
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.1), radius: 4)
    }

    var statusColor: Color {

        let today = Calendar.current.startOfDay(for: Date())
        let renewal = Calendar.current.startOfDay(for: task.renewalDate)

        if renewal <= today {
            return .red   // due today OR overdue
        }

        return .green
    }
}
