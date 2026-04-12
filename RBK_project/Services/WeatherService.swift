protocol WeatherServiceProtocol {
    func getWeather(city: String,
                    completion: @escaping (Result<WeatherModel, NetworkError>) -> Void)
    func getWeather(lat: Double, lon: Double,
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
    func getWeather(lat: Double, lon: Double,
                    completion: @escaping (Result<WeatherModel, NetworkError>) -> Void) {
        
        let endpoint = WeatherEndpoint.currentWeatherByLocation(lat: lat, lon: lon)
        network.request(endpoint: endpoint, completion: completion)
    }
}

