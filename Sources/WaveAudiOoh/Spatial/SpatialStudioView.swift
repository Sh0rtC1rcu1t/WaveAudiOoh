import SwiftUI
import SceneKit

public struct SpatialStudioView: View {
    public init() {}
    public var body: some View {
        VStack(alignment: .leading) {
            Text("3D Spatial Audio Studio")
                .font(.title.bold())
            SceneView(scene: SpatialStudioSceneFactory.makeScene(), options: [.allowsCameraControl, .autoenablesDefaultLighting])
                .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
                .overlay(alignment: .bottomLeading) {
                    Text("PBR mic stands · host chairs · spatial speaker nodes · reflective SeaGlass table")
                        .font(.caption)
                        .padding(10)
                        .background(.ultraThinMaterial, in: Capsule())
                        .padding()
                }
        }
        .seaGlassPanel()
    }
}

public enum SpatialStudioSceneFactory {
    public static func makeScene() -> SCNScene {
        let scene = SCNScene()
        scene.background.contents = NSColorCompat.clear

        let camera = SCNCamera()
        camera.fieldOfView = 55
        let cameraNode = SCNNode()
        cameraNode.camera = camera
        cameraNode.position = SCNVector3(0, 3.2, 7)
        cameraNode.eulerAngles.x = -.pi / 9
        scene.rootNode.addChildNode(cameraNode)

        let table = SCNNode(geometry: SCNBox(width: 5.2, height: 0.18, length: 2.8, chamferRadius: 0.18))
        table.geometry?.materials = [Materials.seaGlass]
        table.position.y = 0
        scene.rootNode.addChildNode(table)

        for x in [-1.6, 1.6] {
            let mic = makeMicNode()
            mic.position = SCNVector3(Float(x), 0.75, 0)
            scene.rootNode.addChildNode(mic)
        }

        for x in [-2.2, 0, 2.2] {
            let speaker = SCNNode(geometry: SCNSphere(radius: 0.18))
            speaker.geometry?.materials = [Materials.coral]
            speaker.position = SCNVector3(Float(x), 1.6, -1.4)
            scene.rootNode.addChildNode(speaker)
        }

        let light = SCNNode()
        light.light = SCNLight()
        light.light?.type = .omni
        light.light?.intensity = 900
        light.position = SCNVector3(0, 5, 3)
        scene.rootNode.addChildNode(light)
        return scene
    }

    private static func makeMicNode() -> SCNNode {
        let root = SCNNode()
        let body = SCNNode(geometry: SCNCylinder(radius: 0.14, height: 0.65))
        body.geometry?.materials = [Materials.graphite]
        body.eulerAngles.x = .pi / 2
        let grille = SCNNode(geometry: SCNSphere(radius: 0.19))
        grille.geometry?.materials = [Materials.aquaMetal]
        grille.position.z = 0.42
        let stand = SCNNode(geometry: SCNCylinder(radius: 0.035, height: 0.8))
        stand.geometry?.materials = [Materials.graphite]
        stand.position.y = -0.42
        root.addChildNode(body)
        root.addChildNode(grille)
        root.addChildNode(stand)
        return root
    }
}

private enum Materials {
    static var seaGlass: SCNMaterial {
        let m = SCNMaterial()
        m.diffuse.contents = Color.cyan.opacity(0.35).compat
        m.metalness.contents = 0.15
        m.roughness.contents = 0.08
        m.transparency = 0.62
        return m
    }
    static var graphite: SCNMaterial {
        let m = SCNMaterial()
        m.diffuse.contents = Color.black.opacity(0.8).compat
        m.metalness.contents = 0.8
        m.roughness.contents = 0.22
        return m
    }
    static var aquaMetal: SCNMaterial {
        let m = SCNMaterial()
        m.diffuse.contents = Color.cyan.opacity(0.9).compat
        m.metalness.contents = 0.65
        m.roughness.contents = 0.18
        return m
    }
    static var coral: SCNMaterial {
        let m = SCNMaterial()
        m.diffuse.contents = Color.orange.opacity(0.85).compat
        m.metalness.contents = 0.25
        m.roughness.contents = 0.28
        return m
    }
}

#if os(macOS)
import AppKit
typealias NSColorCompat = NSColor
extension Color { var compat: NSColor { NSColor(self) } }
#else
import UIKit
typealias NSColorCompat = UIColor
extension Color { var compat: UIColor { UIColor(self) } }
#endif
