//
//  RealExternalScreenManager.swift
//  autoExternalScreen
//
//  Created by 0x67 on 2025-10-17.
//

import SwiftUI
import UIKit
import Combine


@MainActor
class ScreensManager: ObservableObject {
    static let shared = ScreensManager()
    
    @Published var isPlayingOnExternalScreen: Bool = false
    @Published var externalScreenConnected: Bool = false
    @Published var availableScreens: [ScreenInfo] = []
    
    private var externalWindow: UIWindow?
    private var externalViewController: UIViewController?
    
    struct ScreenInfo {
        let screen: UIScreen
        let bounds: CGRect
        let scale: CGFloat
        let displayName: String
        
        init(screen: UIScreen) {
            self.screen = screen
            self.bounds = screen.bounds
            self.scale = screen.scale
            if screen == UIScreen.main {
                self.displayName = "Main Display"
            } else {
                self.displayName = "External Display \(Int(screen.bounds.width))×\(Int(screen.bounds.height))"
            }
        }
    }
    
    private init() {
        setupScreenNotifications()
        updateScreenList()
    }
    
    deinit {
        NotificationCenter.default.removeObserver(self)
    }
    
    private func setupScreenNotifications() {
        // Listen for screen connection notifications
        NotificationCenter.default.addObserver(
            forName: UIScreen.didConnectNotification,
            object: nil,
            queue: .main
        ) { [weak self] notification in
            guard let self = self else { return }
            
            if let screen = notification.object as? UIScreen {
                print("[RealExternalScreenManager] Screen connected: \(screen.bounds)")
                self.handleScreenConnected(screen)
            }
        }
        
        // Listen for screen disconnection notifications
        NotificationCenter.default.addObserver(
            forName: UIScreen.didDisconnectNotification,
            object: nil,
            queue: .main
        ) { [weak self] notification in
            guard let self = self else { return }
            
            if let screen = notification.object as? UIScreen {
                print("[RealExternalScreenManager] Screen disconnected: \(screen.bounds)")
                self.handleScreenDisconnected(screen)
            }
        }
        
        // Listen for screen mode changes
        NotificationCenter.default.addObserver(
            forName: UIScreen.modeDidChangeNotification,
            object: nil,
            queue: .main
        ) { [weak self] notification in
            guard let self = self else { return }
            
            if let screen = notification.object as? UIScreen {
                print("[RealExternalScreenManager] Screen mode changed: \(screen.bounds)")
                self.updateScreenList()
            }
        }
    }
    
    private func updateScreenList() {
        availableScreens = UIScreen.screens.map { ScreenInfo(screen: $0) }
        externalScreenConnected = UIScreen.screens.count > 1
        
        // If external screen was disconnected, stop playing on it
//        if !externalScreenConnected && isPlayingOnExternalScreen {
//            moveVideoToMainScreen()
//        }
        
        print("[RealExternalScreenManager] Updated screen list. Total screens: \(UIScreen.screens.count)")
        for (index, screenInfo) in availableScreens.enumerated() {
            print("  Screen \(index): \(screenInfo.displayName) - \(screenInfo.bounds.width)×\(screenInfo.bounds.height) @\(screenInfo.scale)x")
        }
    }
    
    private func handleScreenConnected(_ screen: UIScreen) {
        updateScreenList()
        
        // Auto-setup external window if this is the first external screen
//        if UIScreen.screens.count == 2 && screen != UIScreen.main {
//            setupExternalWindow(on: screen)
//        }
    }
    
    private func handleScreenDisconnected(_ screen: UIScreen) {
        updateScreenList()
        
        // Clean up external window if it was on the disconnected screen
//        if let externalWindow = externalWindow, externalWindow.screen == screen {
//            cleanupExternalWindow()
//        }
    }
    
    /*
    private func setupExternalWindow(on screen: UIScreen) {
        guard externalWindow == nil else { return }
        
        print("[RealExternalScreenManager] Setting up external window on screen: \(screen.bounds)")
        
        // Create window for external screen
        externalWindow = UIWindow(frame: screen.bounds)
        externalWindow?.screen = screen
        externalWindow?.backgroundColor = .black
        
        // Create view controller for external screen
        externalViewController = ExternalDisplayHostingController()
        externalWindow?.rootViewController = externalViewController
        externalWindow?.isHidden = false
        
        print("[RealExternalScreenManager] External window created and made visible")
    }
    
    private func cleanupExternalWindow() {
        print("[RealExternalScreenManager] Cleaning up external window")
        
        externalWindow?.isHidden = true
        externalWindow?.rootViewController = nil
        externalWindow = nil
        externalViewController = nil
    }
    
    func toggleExternalDisplay() {
        guard externalScreenConnected else {
            print("[RealExternalScreenManager] No external screen available")
            return
        }
        
        if isPlayingOnExternalScreen {
            moveVideoToMainScreen()
        } else {
            moveVideoToExternalScreen()
        }
    }
    
    private func moveVideoToExternalScreen() {
        guard externalScreenConnected else { return }
        
        print("[RealExternalScreenManager] Moving video to external screen")
        
        // Setup external window if not already done
        if externalWindow == nil, UIScreen.screens.count > 1 {
            setupExternalWindow(on: UIScreen.screens[1])
        }
        
        isPlayingOnExternalScreen = true
    }
    
    private func moveVideoToMainScreen() {
        print("[RealExternalScreenManager] Moving video to main screen")
        isPlayingOnExternalScreen = false
    }
    
    // MARK: - Utility Methods
    func getExternalScreen() -> UIScreen? {
        return UIScreen.screens.first { $0 != UIScreen.main }
    }
    
    func getScreenInfo(for screen: UIScreen) -> ScreenInfo? {
        return availableScreens.first { $0.screen == screen }
    }
    
    func getMainScreenInfo() -> ScreenInfo {
        return ScreenInfo(screen: UIScreen.main)
    }
     
     */
}
