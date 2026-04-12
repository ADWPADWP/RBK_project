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
        return WeatherViewModel(service: service)
    }
}

