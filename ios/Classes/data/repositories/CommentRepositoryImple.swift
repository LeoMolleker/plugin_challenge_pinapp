class CommentRepositoryImpl: CommentRepository {
    private let remoteDataSource: CommentRemoteDataSource

    init(remoteDataSource: CommentRemoteDataSource) {
        self.remoteDataSource = remoteDataSource
    }

    func getComments(postId: Int) async throws -> [Comment] {
        let dtos = try await remoteDataSource.fetchComments(postId: postId)
        return dtos.map { $0.toDomain() }
    }
}
