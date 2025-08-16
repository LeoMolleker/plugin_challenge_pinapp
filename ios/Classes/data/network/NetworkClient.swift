import Alamofire

class NetworkClient {
    static let shared = NetworkClient()

    private let session: Session
    private let baseURL = "https://jsonplaceholder.typicode.com/"

    private init() {
        let configuration = URLSessionConfiguration.default
        configuration.timeoutIntervalForRequest = 30

        self.session = Session(configuration: configuration)
    }

    func request<T: Decodable>(_ endpoint: String,
                               method: HTTPMethod = .get,
                               parameters: Parameters? = nil) async throws -> T {

        let url = baseURL + endpoint

        return try await session.request(url, method: method, parameters: parameters)
            .validate()
            .serializingDecodable(T.self)
            .value
    }
}
