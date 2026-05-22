//
//  HomeView.swift
//  Herb
//
//  Created by Rudhin Menon on 2026-05-21.
//
import SwiftUI
import SwiftData

struct HomeView: View {

    @Query(sort: \RenewalTask.renewalDate)
    private var tasks: [RenewalTask]

    @State private var showAddTask = false

    var body: some View {

        NavigationStack {

            ZStack {

                Color(.systemGroupedBackground)
                    .ignoresSafeArea()

                ScrollView {

                    VStack(spacing: 16) {

                        ForEach(tasks) { task in
                            TaskCardView(task: task)
                        }
                    }
                    .padding()
                }
            }
            .navigationTitle("Renewals")
            .toolbar {

                Button {
                    showAddTask = true
                } label: {
                    Image(systemName: "plus.circle.fill")
                        .font(.title2)
                }
            }
            .sheet(isPresented: $showAddTask) {
                AddTaskView()
            }
        }
    }
}
