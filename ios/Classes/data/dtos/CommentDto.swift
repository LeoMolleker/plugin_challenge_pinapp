struct CommentDto: Decodable {
    let postId: Int
    let id: Int
    let name: String?
    let email: String?
    let body: String?
}
