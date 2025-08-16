class GetCommentsUseCase {
    private let repository: CommentRepository

    init(repository: CommentRepository) {
        self.repository = repository
    }

    func callAsFunction(postId: Int) async throws -> [Comment] {
        return try await repository.getComments(postId: postId)
    }
}
