//
//  ViewController.swift
//  LearnUIKit
//
//  Created by Ramdan on 12/09/25.
//

import UIKit
import SwiftUI

class ViewController: UIViewController {
    let label = UILabel()
    let button = UIButton()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .white
        view.addSubview(label)
        view.addSubview(button)
        
        label.text = "Hello, World!"
        label.frame = CGRect(x: 0, y: 0, width: 100, height: 50)
        label.translatesAutoresizingMaskIntoConstraints = false
        
        button.setTitle("Tap Me", for: .normal)
        button.setTitleColor(.systemBlue, for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: #selector(buttonTapped), for: .touchUpInside)

        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            label.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -50),
            
            button.topAnchor.constraint(equalTo: label.bottomAnchor, constant: 20),
            button.centerXAnchor.constraint(equalTo: view.centerXAnchor),
        ])
        
        // Do any additional setup after loading the view.
    }
    
    @objc func buttonTapped() {
//        navigationController?.pushViewController(TableViewController(), animated: true)
        navigationController?.pushViewController(UIHostingController(rootView: SwiftUIView()), animated: true)
    }
    
}

