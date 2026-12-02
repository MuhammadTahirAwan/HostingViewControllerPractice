//
//  ViewController.swift
//  HostingViewControllerPractice
//
//  Created by Tahir Awan on 02/12/2026.
//

import UIKit
import SwiftUI

class ViewController: UIViewController {

    override func viewDidLoad() {
        view.backgroundColor = .systemBackground
        setupOpenButton()
    }
    
    private func setupOpenButton() {
        var config = UIButton.Configuration.filled()
        config.title = "Show SwiftUI View"
        
        let button = UIButton(configuration: config)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: #selector(openSwiftUIScreen), for: .touchUpInside)
        
        view.addSubview(button)
        NSLayoutConstraint.activate([
            button.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            button.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }
    
    @objc private func openSwiftUIScreen() {
        let swiftUIView = DummyView()
        let hostingController = UIHostingController(rootView: swiftUIView)
        present(hostingController, animated: true)
    }


}

