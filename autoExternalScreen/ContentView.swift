//
//  ContentView.swift
//  autoExternalScreen
//
//  Created by 0x67 on 2025-10-17.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var manager = ScreensManager.shared
    
    var body: some View {
        ZStack{
            VideoRenderLayerRepresentable()
                .ignoresSafeArea()
            ViewControlView()
        }
        // Demo: simulate external screen window (in real app this would be a separate window)
        .sheet(isPresented: $manager.isPlayingOnExternalScreen) {
            ExternalScreenView()
        }
    }
}

#Preview {
    ContentView()
}
