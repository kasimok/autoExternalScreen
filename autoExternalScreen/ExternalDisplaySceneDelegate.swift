import UIKit
import SwiftUI

class ExternalDisplaySceneDelegate: UIResponder, UIWindowSceneDelegate {
    
    var window: UIWindow?
    
    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard
            let windowScene = scene as? UIWindowScene,
            session.role == .windowExternalDisplayNonInteractive
        else { return }
        
        let root = ExternalDisplayView() // your SwiftUI view for the TV/projector
        let hosting = UIHostingController(rootView: root)
        
        let window = UIWindow(windowScene: windowScene)
        window.rootViewController = hosting
        self.window = window
        window.isHidden = false // (non-interactive window; no need to be key)
    }
    
}
