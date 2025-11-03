//
//  autoExternalScreenApp.swift
//  autoExternalScreen
//
//  Created by 0x67 on 2025-10-17.
//

import SwiftUI
import UIKit

@main
struct autoExternalScreenApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    
    @StateObject var screenMgr: ExternalScreenManager = ExternalScreenManager.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(screenMgr)
        }
    }
}

