import Alamofire

class CommentRemoteDataSourceImpl: CommentRemoteDataSource {

        private let networkClient: NetworkClient

        init(networkClient: NetworkClient = .shared) {
            self.networkClient = networkClient
        }

    func fetchComments(postId: Int) async throws -> [CommentDto] {
        let parameters: [String: Any] = ["postId": postId]
        
        return try await networkClient.request("comments", parameters: parameters)
    }
}
