# Gym App · Evaluación final (EF) · Aula 3

App iOS con SwiftUI + MVVM que consulta ejercicios por categoría en la API pública de **wger** y guarda tu rutina personal en **Cloud Firestore**, en tiempo real. Tiene dos pestañas: **Ejercicios** y **Mi rutina**.

## Cómo está resuelto

```
GymApp/
├─ ContentView.swift                TabView: Ejercicios y Mi rutina (inyecta RoutineViewModel)
├─ ViewModels/ExercisesViewModel    P01: LoadState (loading/loaded/failed) + fetchExercises(category:)
├─ ViewModels/RoutineViewModel      P03 add/contains · P04 startListening/stopListening
├─ Models/RoutineItem               P03: Codable + @DocumentID (exerciseId, name, category, imageURL, addedAt)
├─ Services/RoutineService          P03 addDocument(from:) · P04 addSnapshotListener en "routine"
├─ Views/ExercisesView              P01: estados + LazyVGrid + Picker de categoría · P02 NavigationLink
├─ Views/ExerciseDetailView         P02 detalle (imagen, nombre, categoría, músculos, descripción) · P03 botón
├─ Views/ExerciseCard / ExerciseImage  Tarjeta con AsyncImage (muchos ejercicios no tienen foto: placeholder)
├─ Views/RoutineView                P04: lista en tiempo real ordenada por addedAt
└─ firestore.rules                  P05: leer todos · crear solo con los campos del modelo · sin editar/borrar
```

## Archivos que ya venían en el proyecto base

| Archivo | Qué hace |
|---|---|
| `GymAppApp.swift` | `FirebaseApp.configure()` |
| `Models/Exercise.swift` | Modelo `Exercise` y `enum ExerciseCategory` (8 categorías) |
| `Models/ExerciseDTO.swift` | DTOs `Decodable` de wger y `toExercise()` |
| `Services/ExerciseAPIService.swift` | `fetchExercises(category:) async throws -> [Exercise]` y `APIError` |
| `Data/SampleExercises.swift` | Datos de ejemplo para los `#Preview` |

API: [wger](https://wger.de/api/v2/), gratis y sin clave (`GET /api/v2/exerciseinfo/?category=11&limit=40`). Tiene límite de consultas por red: si responde **429**, el servicio ya lo convierte en un mensaje claro y la pantalla ofrece «Reintentar».

## Integrantes

| Código | Apellidos y nombres |
|---|---|
| i202509585 | Gustavo Daniel Vila Leyva |
| i202509583 | Katherin Amelia Albarracin Baeza |
| i202403719 | Edward Gino Medrano Panchana |
