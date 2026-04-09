//
//  ViewController.swift
//  RBK_project
//
//  Created by Park Vladislav on 09.04.2026.
//

import UIKit

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        for family in UIFont.familyNames.sorted() {
            print("Family: \(family)")
            for name in UIFont.fontNames(forFamilyName: family) {
                print("   \(name)")
            }
        }
        // Do any additional setup after loading the view.
    }


}

