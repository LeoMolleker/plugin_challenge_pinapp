extension CommentDto {
    func toDomain() -> Comment {
        return Comment(
            postId: self.postId,
            id: self.id,
            name: self.name,
            email: self.email,
            body: self.body
        )
    }
}
