import SwiftUI

// P04: Mi rutina en tiempo real
struct RoutineView: View {
    @Environment(RoutineViewModel.self) private var routine

    var body: some View {
        NavigationStack {
            List(routine.items) { item in
                HStack(spacing: 12) {
                    ExerciseImage(url: item.imageURL.flatMap(URL.init(string:)))
                        .frame(width: 50, height: 65)
                        .clipShape(.rect(cornerRadius: 6))
                    VStack(alignment: .leading) {
                        Text(item.name).font(.headline)
                        HStack(spacing: 4) {
                            Text(item.category)
                            Text("·")
                            Text(item.addedAt, format: .dateTime.day().month().hour().minute())
                        }
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    }
                }
            }
            .overlay {
                if routine.items.isEmpty {
                    ContentUnavailableView("Tu rutina está vacía", systemImage: "list.star",
                                           description: Text("Agrega ejercicios desde su detalle."))
                }
            }
            .navigationTitle("Mi rutina")
        }
    }
}

#Preview {
    RoutineView()
        .environment(RoutineViewModel())
}
