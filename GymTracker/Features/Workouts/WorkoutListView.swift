//
//  WorkoutListView.swift
//  ExerciseTracker
//
//  Created by Peter Daae on 07/09/2026.
//

import SwiftUI
import SwiftData

struct WorkoutListView: View {
    
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \WorkoutSession.date, order: .reverse) private var sessions: [WorkoutSession]
    @State private var showAddWorkout = false
    
    var body: some View {
        List {
            ForEach(sessions) { session in
                NavigationLink {
                    WorkoutDetailView(session: session)
                } label: {
                    HStack {
                        Text(session.title)
                        Spacer()
                        Text(session.date, format: .dateTime.day().month().year())
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .onDelete { offsets in
                for index in offsets {
                    modelContext.delete(sessions[index])
                }
            }
        }
        .overlay {
            if sessions.isEmpty {
                ContentUnavailableView("No workouts yet",
                                       systemImage: "dumbbell",
                                       description: Text("Tap + to log your first workout."))
            }
        }
        .navigationTitle("Workouts")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    showAddWorkout = true
                } label: {
                    Image(systemName: "plus")
                }
            }
        }
        .sheet(isPresented: $showAddWorkout) {
            AddWorkoutView()
        }
    }
}

#Preview {
    let container = try! ModelContainer(for: WorkoutSession.self,
                                        configurations: ModelConfiguration(isStoredInMemoryOnly: true))
    WorkoutSession.samples.forEach { container.mainContext.insert($0) }
    return NavigationStack {
        WorkoutListView()
    }
    .modelContainer(container)
}
