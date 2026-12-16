import SpriteKit

final class GameScene: SKScene {
    private let lanes = 5
    private var plants: [SKShapeNode] = []
    private var lastSpawn: TimeInterval = 0
    private var lastShot: TimeInterval = 0
    private var lastUpdate: TimeInterval = 0
    private var energy = 150
    private var energyLabel: SKLabelNode!

    override func didMove(to view: SKView) {
        backgroundColor = SKColor(red: 0.28, green: 0.48, blue: 0.23, alpha: 1)
        let laneHeight = size.height / CGFloat(lanes)
        for i in 0..<lanes {
            let y = CGFloat(i) * laneHeight + laneHeight / 2
            let lane = SKShapeNode(rectOf: CGSize(width: size.width, height: laneHeight - 3))
            lane.position = CGPoint(x: size.width / 2, y: y)
            lane.fillColor = i.isMultiple(of: 2) ? .init(white: 1, alpha: 0.07) : .init(white: 0, alpha: 0.06)
            lane.strokeColor = .clear
            lane.zPosition = -5
            addChild(lane)
        }
        energyLabel = SKLabelNode(fontNamed: "AvenirNext-Bold")
        energyLabel.fontSize = 18
        energyLabel.fontColor = .white
        energyLabel.horizontalAlignmentMode = .left
        energyLabel.position = CGPoint(x: 18, y: size.height - 34)
        energyLabel.zPosition = 20
        addChild(energyLabel)
        updateEnergyLabel()
        let hint = SKLabelNode(fontNamed: "AvenirNext-Medium")
        hint.text = "Tap PLANT, then tap a lane to place it"
        hint.fontSize = 14
        hint.fontColor = .white.withAlphaComponent(0.85)
        hint.position = CGPoint(x: size.width / 2, y: 16)
        hint.zPosition = 20
        addChild(hint)
    }

    func plant() {
        guard energy >= 50 else { return }
        placementArmed = true
    }
    private var placementArmed = false

    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard placementArmed, let touch = touches.first else { return }
        let point = touch.location(in: self)
        let laneHeight = size.height / CGFloat(lanes)
        let lane = max(0, min(lanes - 1, Int(point.y / laneHeight)))
        let y = CGFloat(lane) * laneHeight + laneHeight / 2
        let plant = SKShapeNode(circleOfRadius: 21)
        plant.fillColor = .systemGreen
        plant.strokeColor = .white
        plant.lineWidth = 2
        plant.position = CGPoint(x: 115, y: y)
        plant.zPosition = 5
        addChild(plant)
        plants.append(plant)
        energy -= 50
        updateEnergyLabel()
        placementArmed = false
    }

    override func update(_ currentTime: TimeInterval) {
        let dt = min(0.05, currentTime - (lastUpdate == 0 ? currentTime : lastUpdate))
        lastUpdate = currentTime
        if currentTime - lastSpawn > 4.0 {
            spawnEnemy()
            lastSpawn = currentTime
        }
        if currentTime - lastShot > 1.2 {
            fireProjectiles()
            lastShot = currentTime
        }
        for node in children where node.name == "enemy" {
            node.position.x -= CGFloat(24 * dt)
            if node.position.x < 0 { node.removeFromParent() }
        }
        for node in children where node.name == "shot" {
            node.position.x += CGFloat(190 * dt)
            if node.position.x > size.width { node.removeFromParent(); continue }
            for enemy in children where enemy.name == "enemy" && enemy.position.y == node.position.y {
                if hypot(enemy.position.x - node.position.x, enemy.position.y - node.position.y) < 24 {
                    enemy.removeFromParent(); node.removeFromParent(); break
                }
            }
        }
    }

    private func spawnEnemy() {
        let lane = Int.random(in: 0..<lanes)
        let y = CGFloat(lane) * (size.height / CGFloat(lanes)) + size.height / CGFloat(lanes) / 2
        let enemy = SKShapeNode(circleOfRadius: 20)
        enemy.fillColor = .systemRed
        enemy.strokeColor = .white
        enemy.position = CGPoint(x: size.width + 25, y: y)
        enemy.name = "enemy"
        enemy.zPosition = 4
        addChild(enemy)
    }

    private func fireProjectiles() {
        for plant in plants {
            let shot = SKShapeNode(circleOfRadius: 6)
            shot.fillColor = .systemYellow
            shot.strokeColor = .clear
            shot.position = CGPoint(x: plant.position.x + 30, y: plant.position.y)
            shot.name = "shot"
            shot.zPosition = 6
            addChild(shot)
        }
    }

    private func updateEnergyLabel() { energyLabel.text = "ENERGY  \(energy)" }
}
