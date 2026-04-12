import Foundation
final class WeatherViewModel {
    
    private let service: WeatherServiceProtocol
    
    init(service: WeatherServiceProtocol) {
        self.service = service
    }
    
    func loadWeather() {
        service.getWeather(city: "Almaty") { result in
            print(result)
        }
    }
}
