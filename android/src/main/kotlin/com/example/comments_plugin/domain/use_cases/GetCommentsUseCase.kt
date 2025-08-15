package com.example.comments_plugin.domain.use_cases

import com.example.comments_plugin.domain.entities.Comment
import com.example.comments_plugin.domain.repositories.CommentRepository

class GetCommentsUseCase(private val repository: CommentRepository) {
    suspend operator fun invoke(postId: Int): List<Comment> {
        return repository.getComments(postId)
    }
}