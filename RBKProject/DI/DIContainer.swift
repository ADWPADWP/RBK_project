final class DIContainer {
        
    private let networkService: NetworkServiceProtocol
    
    init() {
        self.networkService = NetworkService()
    }
}


extension DIContainer {
    
    func makeWeatherService() -> WeatherServiceProtocol {
        return WeatherService(network: networkService)
    }
    func makeWeatherViewModel() -> WeatherViewModel {
        let service = makeWeatherService()
        let location = makeLocationManager()
        return WeatherViewModel(service: service, location: location)
    }
}


extension DIContainer {
    
    func makeLocationManager() -> LocationManagerProtocol {
        LocationManager()
    }
}
