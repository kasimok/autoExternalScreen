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

struct ViewControlView: View {
    var body: some View {
        Button {
            debugPrint("Button Clicked")
        } label: {
            Image(systemName: "play.circle")
                .resizable()
                .frame(width: 44, height: 44)
        }

    }
}

#Preview {
    ContentView()
}
