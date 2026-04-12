enum NetworkError: Error {
    case noInternet
    case timeout
    case serverError(statusCode: Int)
    case decodingError
    case invalidURL
    case unknown(Error)
}
