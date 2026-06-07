import SwiftUI
import Combine

struct PageCurlModifier: AnimatableModifier {
    var progress: CGFloat // 0 = flat, 1 = fully curled

    var animatableData: CGFloat {
        get { progress }
        set { progress = newValue }
    }

    func body(content: Content) -> some View {
        content
            .rotation3DEffect(
                .degrees(Double(progress) * -180),
                axis: (x: 0, y: 1, z: 0),
                anchor: .trailing,
                perspective: 0.3
            )
            .opacity(progress < 0.5 ? 1 : 0)
    }
}

struct PageCurlView<Front: View, Back: View>: View {
    let front: Front
    let back: Back
    @Binding var isFlipped: Bool

    @State private var progress: CGFloat = 0

    var body: some View {
        ZStack {
            // Trang sau (back)
            back
                .opacity(progress > 0.5 ? 1 : 0)

            // Trang trước (front)
            front
                .modifier(PageCurlModifier(progress: progress))
        }
        .onChange(of: isFlipped) { _, flipped in
            withAnimation(.easeInOut(duration: 0.6)) {
                progress = flipped ? 1 : 0
            }
        }
    }
}

// MARK: - Page turn manager
class PageTurnManager: ObservableObject {
    @Published var isFlipping = false
    @Published var flipProgress: CGFloat = 0

    func flipForward(completion: @escaping () -> Void) {
        guard !isFlipping else { return }
        isFlipping = true

        withAnimation(.easeInOut(duration: 0.5)) {
            flipProgress = 1
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            completion()
            self.flipProgress = 0
            self.isFlipping = false
        }
    }

    func flipBackward(completion: @escaping () -> Void) {
        flipForward(completion: completion)
    }
}
