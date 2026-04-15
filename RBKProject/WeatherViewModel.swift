import Foundation
import CoreLocation
final class WeatherViewModel {
    
    private let weatherService: WeatherServiceProtocol
    private var locationManager: LocationManagerProtocol
    
    init(service: WeatherServiceProtocol, location: LocationManagerProtocol) {
        self.weatherService = service
        self.locationManager = location
        setupBindings()
    }
    
    private func setupBindings() {
        locationManager.onLocationUpdate = { [weak self] coordinate in
            self?.loadWeather(lat: coordinate.latitude,
                              lon: coordinate.longitude)
        }
    }
    
    func requestLocation() {
        locationManager.requestLocation()
        
    }
    
    private func loadWeather(lat: Double, lon: Double) {
        weatherService.getWeather(lat: lat, lon: lon) { result in
            switch result {
            case .success(let data):
                print("Погода:", data)
            case .failure(let error):
                print("Ошибка:", error)
            }
        }
    }
}
