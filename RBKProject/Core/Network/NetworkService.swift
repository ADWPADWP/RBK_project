import Foundation

final class NetworkService: NetworkServiceProtocol {

    func request<T: Decodable>(
        endpoint: Endpoint,
        completion: @escaping (Result<T, NetworkError>) -> Void
    ) {

        guard var components = URLComponents(string: endpoint.baseURL + endpoint.path) else {
            completion(.failure(.invalidURL))
            return
        }

        components.queryItems = endpoint.queryItems

        guard let url = components.url else {
            completion(.failure(.invalidURL))
            return
        }

        var request = URLRequest(url: url)
        request.httpMethod = endpoint.method
        request.httpBody = endpoint.body
        request.allHTTPHeaderFields = endpoint.headers

        let task = URLSession.shared.dataTask(with: request) { data, response, error in

            if let error = error as? URLError {
                switch error.code {
                case .notConnectedToInternet:
                    completion(.failure(.noInternet))
                case .timedOut:
                    completion(.failure(.timeout))
                default:
                    completion(.failure(.unknown(error)))
                }
                return
            }

            guard let httpResponse = response as? HTTPURLResponse else {
                completion(.failure(.unknown(NSError())))
                return
            }

            if !(200...299).contains(httpResponse.statusCode) {
                completion(.failure(.serverError(statusCode: httpResponse.statusCode)))
                return
            }

            guard let data = data else {
                completion(.failure(.unknown(NSError())))
                return
            }

            do {
                let decoded = try JSONDecoder().decode(T.self, from: data)
                completion(.success(decoded))
            } catch {
                completion(.failure(.decodingError))
            }
        }

        task.resume()
    }
}
