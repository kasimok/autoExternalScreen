//
//  ExternalDisplayViewController.swift
//  autoExternalScreen
//
//  Created by 0x67 on 2025-10-17.
//

import UIKit

class ExternalDisplayViewController: UIViewController {
    
    lazy var videoContainerView: UIView = {
        let view = UIView()
        view.backgroundColor = .black
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .black
        setupViews()
    }
    
    private func setupViews() {
        view.addSubview(videoContainerView)
        
        NSLayoutConstraint.activate([
            videoContainerView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            videoContainerView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            videoContainerView.topAnchor.constraint(equalTo: view.topAnchor),
            videoContainerView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
}