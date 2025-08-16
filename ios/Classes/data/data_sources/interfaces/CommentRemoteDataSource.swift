protocol CommentRemoteDataSource {
    func fetchComments(postId: Int) async throws -> [CommentDto]
}
