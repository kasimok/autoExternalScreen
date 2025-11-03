import UIKit
import SwiftUI
/**
 On External Screen Connect:
 -NOTE: simulator's duplicated call, does not happen on real device.
    "scene(_:willConnectTo:options:)..."
    "sceneWillEnterForeground"
    "sceneDidDisconnect..."
 
    "scene(_:willConnectTo:options:)..."
    "sceneWillEnterForeground"
 
 On External Screen Disconnect:
    "sceneDidDisconnect..."
 */

class ExternalDisplaySceneDelegate: UIResponder, UIWindowSceneDelegate {
    
    var window: UIWindow?
    
    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        debugPrint("scene(_:willConnectTo:options:)...")
        guard
            let windowScene = scene as? UIWindowScene,
            session.role == .windowExternalDisplayNonInteractive
        else { return }
        
        let root = VideoRenderLayerRepresentable().ignoresSafeArea()
        let hosting = UIHostingController(rootView: root)
        
        let window = UIWindow(windowScene: windowScene)
        window.rootViewController = hosting
        self.window = window
        window.isHidden = false
        
        ExternalScreenManager.shared.externalScreenConnected = true
    }
    
    func sceneDidDisconnect(_ scene: UIScene) {
        debugPrint("sceneDidDisconnect...")
        ExternalScreenManager.shared.externalScreenConnected = false
    }
    
    func preferredWindowingControlStyle(for windowScene: UIWindowScene) -> UIWindowScene.WindowingControlStyle {
        .minimal
    }
    
    func sceneWillResignActive(_ scene: UIScene) {
        debugPrint("sceneWillResignActive")
    }
    
    func scene(_ scene: UIScene, didUpdate userActivity: NSUserActivity) {
        debugPrint("sceneDidUpdateUserActivity")
    }
    
    func scene(_ scene: UIScene, continue userActivity: NSUserActivity) {
        debugPrint("sceneContinueUserActivity")
    }
    
    func sceneWillEnterForeground(_ scene: UIScene) {
        debugPrint("sceneWillEnterForeground")
    }
}
