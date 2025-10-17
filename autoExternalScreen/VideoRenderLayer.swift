//
//  VideoRenderLayer.swift
//  autoExternalScreen
//
//  Created by 0x67 on 2025-10-17.
//
import UIKit

class VideoRenderLayer: CALayer {
    
    private var textLayer: CATextLayer?
    
    override init() {
        super.init()
        setupTextLayer()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupTextLayer()
    }
    
    override init(layer: Any) {
        super.init(layer: layer)
        setupTextLayer()
    }
        
    private func setupTextLayer() {
        // Create and configure the text layer
        textLayer = CATextLayer()
        textLayer?.string = "Placeholder layer"
        textLayer?.font = UIFont.systemFont(ofSize: 16)
        textLayer?.fontSize = 16
        textLayer?.foregroundColor = UIColor.white.cgColor
        textLayer?.alignmentMode = .center
        textLayer?.isWrapped = true
        textLayer?.contentsScale = contentsScale // Use the layer's current contentsScale; owning view should update this based on context
        
        // Add the text layer as a sublayer
        if let textLayer = textLayer {
            addSublayer(textLayer)
        }
    }
    
    override func layoutSublayers() {
        super.layoutSublayers()
        
        // Position and size the text layer
        if let textLayer = textLayer {
            textLayer.frame = bounds.insetBy(dx: 80, dy: 80)
            textLayer.contentsScale = contentsScale
        }
        
    }
    
    override func draw(in ctx: CGContext) {
        // fill with black
        ctx.setFillColor(UIColor.black.cgColor)
        ctx.fill(self.bounds)
        
        // Draw green border
        ctx.setStrokeColor(UIColor.green.cgColor)
        ctx.setLineWidth(1.0)
        ctx.stroke(self.bounds)
    }
    
    // Method to update the text content
    func updateText(_ newText: String) {
        textLayer?.string = newText
    }
    
    // Method to update text properties
    func updateTextProperties(font: UIFont? = nil, color: UIColor? = nil) {
        if let font = font {
            textLayer?.font = font
            textLayer?.fontSize = font.pointSize
        }
        if let color = color {
            textLayer?.foregroundColor = color.cgColor
        }
    }
    
    // Update the layer and text layer scale using a screen from context (e.g., view.window?.windowScene?.screen)
    func updateForScreen(_ screen: UIScreen) {
        let scale = screen.scale
        contentsScale = scale
        textLayer?.contentsScale = scale
        setNeedsDisplay()
        setNeedsLayout()
    }

    // Update the layer and text layer scale directly with a provided display scale (e.g., from a traitCollection)
    func updateDisplayScale(_ scale: CGFloat) {
        contentsScale = scale
        textLayer?.contentsScale = scale
        setNeedsDisplay()
        setNeedsLayout()
    }
}
