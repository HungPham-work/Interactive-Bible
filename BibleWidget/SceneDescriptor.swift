import SpriteKit

struct BookTheme {
    let particleColor: SKColor
    let birthRate: CGFloat
    let ambientMood: AmbientMood

    enum AmbientMood {
        case divine      // vàng ấm — Genesis, Psalms
        case fire        // cam đỏ — Exodus, Revelation
        case water       // xanh lạnh — Jonah, Ezekiel
        case dark        // tối tím — Job, Lamentations
        case neutral     // trắng bạc — mặc định
    }
}

struct ChapterVariant {
    let birthRateMultiplier: CGFloat  // 1.0 = giữ nguyên theme
    let particleSizeMultiplier: CGFloat
    // Sau này thêm: triggerAnimation, spineCharacter, v.v.
}

struct SceneDescriptor {
    let theme: BookTheme
    let variant: ChapterVariant

    static let `default` = SceneDescriptor(
        theme: BookTheme(
            particleColor: SKColor(red: 1, green: 0.85, blue: 0.4, alpha: 1),
            birthRate: 6,
            ambientMood: .neutral
        ),
        variant: ChapterVariant(birthRateMultiplier: 1.0, particleSizeMultiplier: 1.0)
    )
}
