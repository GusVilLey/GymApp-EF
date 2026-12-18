import SwiftUI

// P02: detalle · P03: guardar en Firestore
struct ExerciseDetailView: View {
    let exercise: Exercise
    @Environment(RoutineViewModel.self) private var routine

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                ExerciseImage(url: exercise.imageURL)
                    .frame(height: 280)
                    .clipShape(.rect(cornerRadius: 16))

                Text(exercise.name)
                    .font(.largeTitle.bold())

                Text(exercise.category)
                    .foregroundStyle(.tint)

                if !exercise.muscles.isEmpty {
                    Text("Músculos: \(exercise.muscles.joined(separator: ", "))")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                Text(exercise.summary)

                Button {
                    routine.add(exercise)
                } label: {
                    Label(routine.contains(exercise) ? "En mi rutina" : "Agregar a mi rutina",
                          systemImage: routine.contains(exercise) ? "checkmark" : "plus")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .disabled(routine.contains(exercise))
            }
            .padding()
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        ExerciseDetailView(exercise: SampleExercises.all[0])
    }
    .environment(RoutineViewModel())
}
