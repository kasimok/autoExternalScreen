//
//  ExternalDisplaySceneDelegate 2.swift
//  autoExternalScreen
//
//  Created by 0x67 on 2025-11-03.
//


import UIKit
import SwiftUI

class DefaultSceneDelegate: UIResponder, UIWindowSceneDelegate {
    
    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard
            let windowScene = scene as? UIWindowScene,
            session.role == .windowApplication
        else { return }
        
        let root = ContentView() // your SwiftUI view for the TV/projector
        let hosting = UIHostingController(rootView: root)
        
        let window = UIWindow(windowScene: windowScene)
        window.rootViewController = hosting
        self.window = window
        window.isHidden = false // (non-interactive window; no need to be key)

    }

    func sceneDidDisconnect(_ scene: UIScene) {
        // Handle scene disconnect, e.g., external screen removed
    }

    func sceneDidBecomeActive(_ scene: UIScene) {}
    func sceneWillResignActive(_ scene: UIScene) {}
    func sceneWillEnterForeground(_ scene: UIScene) {}
    func sceneDidEnterBackground(_ scene: UIScene) {}
}
