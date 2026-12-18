import SwiftUI

// Dos pestañas: la API de wger (P01) y Mi rutina en Firestore (P04)
struct ContentView: View {
    @State private var routine = RoutineViewModel()

    var body: some View {
        TabView {
            ExercisesView()
                .tabItem { Label("Ejercicios", systemImage: "dumbbell.fill") }
            RoutineView()
                .tabItem { Label("Mi rutina", systemImage: "list.bullet") }
        }
        .environment(routine)
        // P04: el listener vive mientras la app esté abierta
        .task { routine.startListening() }
        .onDisappear { routine.stopListening() }
        .alert("Error", isPresented: Binding(
            get: { routine.errorMessage != nil },
            set: { if !$0 { routine.errorMessage = nil } }
        )) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(routine.errorMessage ?? "")
        }
    }
}

#Preview {
    ContentView()
}
