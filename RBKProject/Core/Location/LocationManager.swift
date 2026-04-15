import CoreLocation

protocol LocationManagerProtocol {
    var onLocationUpdate: ((CLLocationCoordinate2D) -> Void)? { get set }
    func requestLocation()
}

final class LocationManager: NSObject, LocationManagerProtocol {
    
    private let manager = CLLocationManager()
    
    var onLocationUpdate: ((CLLocationCoordinate2D) -> Void)?
    var onError: ((Error) -> Void)?
    
    override init() {
        super.init()
        manager.delegate = self
    }
    
    func requestLocation() {
        let status = manager.authorizationStatus
        
        switch status {
        case .notDetermined:
            manager.requestWhenInUseAuthorization()
            
        case .authorizedWhenInUse, .authorizedAlways:
            manager.requestLocation()
            
        case .denied, .restricted:
            print("Нет доступа к геолокации")
            
        @unknown default:
            break
        }
    }
}


extension LocationManager: CLLocationManagerDelegate {
    
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        requestLocation()
    }
    
    func locationManager(_ manager: CLLocationManager,
                         didUpdateLocations locations: [CLLocation]) {
        
        guard let location = locations.first else { return }
        
        let coordinate = location.coordinate
        print("Координаты:", coordinate.latitude, coordinate.longitude)
        
        onLocationUpdate?(coordinate)
    }
    
    func locationManager(_ manager: CLLocationManager,
                         didFailWithError error: Error) {
        print("Ошибка геолокации:", error)
        onError?(error)
    }
}
