//
//  ViewController.swift
//  RBK_project
//
//  Created by Park Vladislav on 09.04.2026.
//

import UIKit
import SnapKit
class ViewController: UIViewController {
    let testLabel = {
        let label = UILabel()
        label.attributedText = AppTextStyle.SFMedium32.attributed("Hello", color: .main)
        return label
    }()
    override func viewDidLoad() {
        super.viewDidLoad()
 
        view.backgroundColor = .orange
        let container = DIContainer()
        let viewModel = container.makeWeatherViewModel()
        viewModel.loadWeather()
        view.addSubview(testLabel)
        setUpConstraints()
        // Do any additional setup after loading the view.
    }
    
    func setUpConstraints() {
        testLabel.snp.makeConstraints { make in
            make.center.equalToSuperview()
        }
    }

}

