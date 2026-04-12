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
        networkService.request(
            endpoint: WeatherEndpoint.currentWeather(city: "Almaty")
        ) { (result: Result<WeatherModel, NetworkError>) in
            
            switch result {
            case .success(let data):
                print("Город:", data.name)
                print("Температура:", data.main.temp)
                print("Описание:", data.weather.first?.description ?? "")
                
            case .failure(let error):
                print("Ошибка:", error)
            }
        }
        print("asdasd")
        // Do any additional setup after loading the view.
    }


}

