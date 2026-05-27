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
    @State private var selectedTask: RenewalTask?

    @Environment(\.modelContext) private var context
    
    private func deleteTasks(at offsets: IndexSet) {

        for index in offsets {
            let task = tasks[index]
            context.delete(task)
        }
    }

    var body: some View {

        NavigationStack {

            ZStack {

                Color(.systemGroupedBackground)
                    .ignoresSafeArea()

                List {

                    ForEach(tasks) { task in
                        TaskCardView(task: task)
                            .contentShape(Rectangle())
                            .onTapGesture {
                                selectedTask = task
                            }
                    }
                    .onDelete(perform: deleteTasks)
                }
                .listStyle(.plain)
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
            .sheet(item: $selectedTask) { task in
                TaskDetailView(task: task)
            }
        }
    }
}
