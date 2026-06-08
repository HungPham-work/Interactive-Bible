import SpriteKit

struct SceneDirector {

    static func descriptor(for page: ContentView.AppPage) -> SceneDescriptor {
        switch page {
        case .tableOfContents, .bookIntro:
            return .default

        case .chapter(let book, let chapter):
            let theme = bookTheme(for: book.name)
            let variant = chapterVariant(chapter: chapter.chapter, theme: theme)
            return SceneDescriptor(theme: theme, variant: variant)
        }
    }

    // MARK: - Book themes
    private static func bookTheme(for bookName: String) -> BookTheme {
        switch bookName {
        case "Sáng-thế Ký":
            return BookTheme(
                particleColor: SKColor(red: 1.0, green: 0.88, blue: 0.5, alpha: 1),
                birthRate: 8,
                ambientMood: .divine
            )
        case "Xuất Ê-díp-tô Ký":
            return BookTheme(
                particleColor: SKColor(red: 1.0, green: 0.5, blue: 0.2, alpha: 1),
                birthRate: 12,
                ambientMood: .fire
            )
        case "Gióp":
            return BookTheme(
                particleColor: SKColor(red: 0.6, green: 0.55, blue: 0.8, alpha: 1),
                birthRate: 4,
                ambientMood: .dark
            )
        case "Thi-thiên":
            return BookTheme(
                particleColor: SKColor(red: 1.0, green: 0.92, blue: 0.6, alpha: 1),
                birthRate: 7,
                ambientMood: .divine
            )
        case "Giô-na":
            return BookTheme(
                particleColor: SKColor(red: 0.4, green: 0.75, blue: 1.0, alpha: 1),
                birthRate: 6,
                ambientMood: .water
            )
        case "Khải-huyền":
            return BookTheme(
                particleColor: SKColor(red: 1.0, green: 0.3, blue: 0.2, alpha: 1),
                birthRate: 14,
                ambientMood: .fire
            )
        default:
            return BookTheme(
                particleColor: SKColor(red: 1, green: 0.85, blue: 0.4, alpha: 1),
                birthRate: 6,
                ambientMood: .neutral
            )
        }
    }

    // MARK: - Chapter variants
    private static func chapterVariant(chapter: Int, theme: BookTheme) -> ChapterVariant {
        // Chapter đầu mỗi sách: particle nhiều hơn một chút
        if chapter == 1 {
            return ChapterVariant(birthRateMultiplier: 1.5, particleSizeMultiplier: 1.2)
        }
        return ChapterVariant(birthRateMultiplier: 1.0, particleSizeMultiplier: 1.0)
    }
}
