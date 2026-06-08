import SpriteKit

class BibleScene: SKScene {

    private var currentDescriptor: SceneDescriptor = .default

    override func didMove(to view: SKView) {
        backgroundColor = .clear
        scaleMode = .resizeFill
        apply(.default)
    }

    func apply(_ descriptor: SceneDescriptor) {
        removeAllChildren()
        currentDescriptor = descriptor
        addBaseDust()
        addFloatingMotes()
        addRareSparks()
    }

    // MARK: - Layer 1
    private func addBaseDust() {
        let e = SKEmitterNode()
        e.particleTexture = makeSparkTexture(size: 4)
        e.particleBirthRate      = currentDescriptor.theme.birthRate * currentDescriptor.variant.birthRateMultiplier
        e.particleColor          = currentDescriptor.theme.particleColor
        e.particleColorBlendFactor = 1.0
        e.particleBlendMode      = .add
        e.particleLifetime       = 6
        e.particleLifetimeRange  = 3
        e.emissionAngle          = .pi / 2
        e.emissionAngleRange     = .pi / 3
        e.particleSpeed          = 20
        e.particleSpeedRange     = 14
        e.particleAlpha          = 0.45
        e.particleAlphaRange     = 0.2
        e.particleAlphaSpeed     = -0.06
        e.particleScale          = 0.35 * currentDescriptor.variant.particleSizeMultiplier
        e.particleScaleRange     = 0.2
        e.particleScaleSpeed     = -0.03
        e.position               = CGPoint(x: size.width / 2, y: 5)
        e.particlePositionRange  = CGVector(dx: size.width * 0.95, dy: 0)
        addChild(e)
    }

    // MARK: - Layer 2
    private func addFloatingMotes() {
        let e = SKEmitterNode()
        e.particleTexture = makeSparkTexture(size: 8)
        e.particleBirthRate      = 2.5
        e.particleColor          = currentDescriptor.theme.particleColor
        e.particleColorBlendFactor = 1.0
        e.particleBlendMode      = .add
        e.particleLifetime       = 9
        e.particleLifetimeRange  = 4
        e.emissionAngle          = .pi / 2
        e.emissionAngleRange     = .pi / 1.5
        e.particleSpeed          = 10
        e.particleSpeedRange     = 8
        e.particleAlpha          = 0.6
        e.particleAlphaRange     = 0.2
        e.particleAlphaSpeed     = -0.05
        e.particleScale          = 0.5 * currentDescriptor.variant.particleSizeMultiplier
        e.particleScaleRange     = 0.3
        e.particleScaleSpeed     = -0.025
        e.position               = CGPoint(x: size.width / 2, y: 20)
        e.particlePositionRange  = CGVector(dx: size.width * 0.8, dy: 20)
        addChild(e)
    }

    // MARK: - Layer 3
    private func addRareSparks() {
        let e = SKEmitterNode()
        e.particleTexture = makeSparkTexture(size: 6)
        e.particleBirthRate      = 0.8
        e.particleColor          = SKColor(red: 1.0, green: 0.97, blue: 0.85, alpha: 1)
        e.particleColorBlendFactor = 1.0
        e.particleBlendMode      = .add
        e.particleLifetime       = 2.5
        e.particleLifetimeRange  = 1.5
        e.emissionAngle          = .pi / 2
        e.emissionAngleRange     = .pi / 6
        e.particleSpeed          = 35
        e.particleSpeedRange     = 20
        e.particleAlpha          = 0.9
        e.particleAlphaRange     = 0.1
        e.particleAlphaSpeed     = -0.35
        e.particleScale          = 0.7
        e.particleScaleRange     = 0.3
        e.particleScaleSpeed     = -0.15
        e.position               = CGPoint(x: size.width / 2, y: 5)
        e.particlePositionRange  = CGVector(dx: size.width * 0.6, dy: 0)
        addChild(e)
    }

    // MARK: - Texture
    private func makeSparkTexture(size s: CGFloat) -> SKTexture {
        let ctx = CGContext(
            data: nil,
            width: Int(s), height: Int(s),
            bitsPerComponent: 8, bytesPerRow: 0,
            space: CGColorSpaceCreateDeviceRGB(),
            bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue
        )!
        let center = CGPoint(x: s / 2, y: s / 2)
        let gradient = CGGradient(
            colorsSpace: CGColorSpaceCreateDeviceRGB(),
            colors: [
                CGColor(red: 1, green: 0.95, blue: 0.6, alpha: 1),
                CGColor(red: 1, green: 0.85, blue: 0.3, alpha: 0)
            ] as CFArray,
            locations: [0, 1]
        )!
        ctx.drawRadialGradient(
            gradient,
            startCenter: center, startRadius: 0,
            endCenter: center, endRadius: s / 2,
            options: []
        )
        return SKTexture(cgImage: ctx.makeImage()!)
    }
}
