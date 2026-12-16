import SwiftUI
import SpriteKit

struct ContentView: View {
    @State private var scene = GameScene(size: CGSize(width: 960, height: 540))

    var body: some View {
        GeometryReader { proxy in
            ZStack(alignment: .top) {
                SpriteView(scene: scene)
                    .ignoresSafeArea()
                HStack(spacing: 12) {
                    Text("LANE DEFENSE • PROTOTYPE")
                        .font(.system(size: 13, weight: .heavy, design: .rounded))
                    Spacer()
                    Button("Plant · 50") { scene.plant() }
                        .font(.system(size: 15, weight: .bold, design: .rounded))
                        .padding(.horizontal, 16).padding(.vertical, 10)
                        .background(.green.opacity(0.9), in: Capsule())
                        .foregroundStyle(.black)
                }
                .padding(.horizontal, 18).padding(.top, 10)
            }
            .frame(width: proxy.size.width, height: proxy.size.height)
        }
    }
}
