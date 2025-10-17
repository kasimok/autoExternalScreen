//
//  ExternalScreenView.swift
//  autoExternalScreen
//
//  Created by 0x67 on 2025-10-17.
//

import SwiftUI

struct ExternalScreenView: View {
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            // This will contain the video render layer when moved to external screen
            VideoRenderLayerRepresentable()
                .ignoresSafeArea()
            
            VStack {
                Spacer()
                HStack {
                    Spacer()
                    Text("External Display")
                        .foregroundColor(.white)
                        .font(.caption)
                        .padding(8)
                        .background(Color.black.opacity(0.7))
                        .cornerRadius(8)
                        .padding()
                }
            }
        }
    }
}

#Preview {
    ExternalScreenView()
}
