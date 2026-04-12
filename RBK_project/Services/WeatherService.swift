protocol WeatherServiceProtocol {
    func getWeather(city: String,
                    completion: @escaping (Result<WeatherModel, NetworkError>) -> Void)
}


final class WeatherService: WeatherServiceProtocol {
    
    private let network: NetworkServiceProtocol
    
    init(network: NetworkServiceProtocol) {
        self.network = network
    }
    
    func getWeather(city: String,
                    completion: @escaping (Result<WeatherModel, NetworkError>) -> Void) {
        
        let endpoint = WeatherEndpoint.currentWeather(city: city)
        
        network.request(endpoint: endpoint, completion: completion)
    }
}

