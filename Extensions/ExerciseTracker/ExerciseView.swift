//
//  ExerciseSessionView.swift
//  ExerciseTracker
//
//  Created by Peter Daae on 07/09/2026.
//

import SwiftUI

struct ExerciseSessionView: View {
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                
                HStack {
                    Text("Liste av dager")
                        .font(.title)
                    Spacer()
                    NavigationLink {
                        ExerciseInputFieldsView()
                    } label: {
                        Image(systemName: "plus")
                            .font(.title2)
                            .foregroundStyle(.black)
                    }
                }
                .padding(.horizontal)
                
                LazyVStack(spacing: 16) {
                    ForEach(exercises) { exercise in
                        NavigationLink {
                            ExerciseDetailsView(exerciseData: exercise)
                        } label: {
                            HStack {
                                Text(exercise.titleSessionExercise)
                                Spacer()
                                Text(exercise.dateSessionExercise)
                            }
                            .padding()
                            .background(Color(uiColor: .secondarySystemBackground))
                            .cornerRadius(12)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal)
            }
        }
    }
}

#Preview {
    NavigationStack {
        ExerciseSessionView()
    }
}
