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
                    .frame(width: 12, height: 12)
            }

            Text(task.renewalDate.formatted(date: .abbreviated, time: .omitted))
                .foregroundColor(.secondary)

            Text(task.frequency.rawValue)
                .font(.caption)
                .padding(6)
                .background(Color.blue.opacity(0.1))
                .cornerRadius(8)
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(20)
        .shadow(radius: 2)
    }

    var statusColor: Color {

        if Calendar.current.isDateInToday(task.renewalDate) {
            return .red
        }

        return .green
    }
}
