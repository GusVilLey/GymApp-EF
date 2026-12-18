import SwiftUI

// Imagen del ejercicio con AsyncImage y sus fases (P01)
struct ExerciseImage: View {
    let url: URL?

    var body: some View {
        AsyncImage(url: url) { phase in
            switch phase {
            case .success(let image):
                image.resizable().scaledToFill()
            case .failure:
                placeholder(systemImage: "photo")
            default:
                if url == nil {
                    placeholder(systemImage: "dumbbell")
                } else {
                    ProgressView()
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(.quaternary)
                }
            }
        }
        .clipped()
    }

    private func placeholder(systemImage: String) -> some View {
        Image(systemName: systemImage)
            .font(.largeTitle)
            .foregroundStyle(.secondary)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(.quaternary)
    }
}

#Preview {
    ExerciseImage(url: nil)
        .frame(width: 160, height: 120)
}
