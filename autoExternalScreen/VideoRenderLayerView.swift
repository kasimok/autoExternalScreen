import SwiftUI
import UIKit

struct VideoRenderLayerRepresentable: UIViewRepresentable {
    func makeUIView(context: Context) -> HostingView {
        HostingView()
    }
    
    func updateUIView(_ uiView: HostingView, context: Context) {
        uiView.setNeedsLayout()
        uiView.videoLayer?.setNeedsDisplay()
    }
    
    class HostingView: UIView {
        override class var layerClass: AnyClass {
            VideoRenderLayer.self
        }
        
        var videoLayer: VideoRenderLayer? {
            layer as? VideoRenderLayer
        }
        
        override init(frame: CGRect) {
            super.init(frame: frame)
            backgroundColor = .clear
        }
        
        required init?(coder: NSCoder) {
            fatalError("init(coder:) has not been implemented")
        }
        
        override func layoutSubviews() {
            super.layoutSubviews()
            videoLayer?.setNeedsDisplay()
        }
    }
}

#Preview {
    VideoRenderLayerRepresentable()
        .frame(width: 300, height: 200)
}
