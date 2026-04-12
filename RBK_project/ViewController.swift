//
//  ViewController.swift
//  RBK_project
//
//  Created by Park Vladislav on 09.04.2026.
//

import UIKit

class ViewController: UIViewController {
    let networkService = NetworkService()
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .orange
        let container = DIContainer()
        let viewModel = container.makeWeatherViewModel()
        viewModel.loadWeather()
        // Do any additional setup after loading the view.
    }


}

