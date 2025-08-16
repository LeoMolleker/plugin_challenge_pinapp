protocol CommentRepository {
    func getComments(postId: Int) async throws -> [Comment]
}
