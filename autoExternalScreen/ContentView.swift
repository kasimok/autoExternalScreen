//
//  ContentView.swift
//  autoExternalScreen
//
//  Created by 0x67 on 2025-10-17.
//

import SwiftUI

struct ContentView: View {
    
    var body: some View {
        ZStack{
            VideoRenderLayerRepresentable()
                .ignoresSafeArea()
            ViewControlView()
        }
    }
}

#Preview {
    ContentView()
}
