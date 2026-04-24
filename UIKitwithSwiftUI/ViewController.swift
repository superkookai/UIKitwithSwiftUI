//
//  ViewController.swift
//  UIKitwithSwiftUI
//
//  Created by Mohammad Azam on 3/22/23.
//

import UIKit
import SwiftUI

class ViewController: UIViewController {

    lazy var navigateToStocksButton: UIButton = {
        let button = UIButton(type: .roundedRect)
        button.setTitle("Navigate to Stocks", for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        view.backgroundColor = UIColor.white
        
        navigateToStocksButton.addAction(UIAction { _ in
            // navigate to stock list screen
            self.navigationController?.pushViewController(UIHostingController(rootView: StockListScreen()), animated: true)
            
        }, for: .touchUpInside)
        
        view.addSubview(navigateToStocksButton)
        
        navigateToStocksButton.centerXAnchor.constraint(equalTo: view.centerXAnchor).isActive = true
        navigateToStocksButton.centerYAnchor.constraint(equalTo: view.centerYAnchor).isActive = true
    }

}

