//
//  ContentView.swift
//  autoExternalScreen
//
//  Created by 0x67 on 2025-10-17.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var screenMgr: ExternalScreenManager
    
    var body: some View {
        ZStack{
            if screenMgr.externalScreenConnected {
                Text("Video is connected on external screen")
            } else {
                VideoRenderLayerRepresentable()
                    .ignoresSafeArea()
            }
            ViewControlView()
        }
    }
}

#Preview {
    ContentView()
}
