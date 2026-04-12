import Foundation
enum WeatherEndpoint: Endpoint {
    
    case currentWeather(city: String)
    
    var baseURL: String {
        return "https://api.openweathermap.org"
    }
    
    var path: String {
        return "/data/2.5/weather"
    }
    
    var method: String {
        return "GET"
    }
    
    var headers: [String : String]? {
        return nil
    }
    
    var queryItems: [URLQueryItem]? {
        switch self {
        case .currentWeather(let city):
            return [
                URLQueryItem(name: "q", value: city),
                URLQueryItem(name: "appid", value: Constants.apiKey),
                URLQueryItem(name: "units", value: "metric")
            ]
        }
    }
    
    var body: Data? {
        return nil
    }
}
