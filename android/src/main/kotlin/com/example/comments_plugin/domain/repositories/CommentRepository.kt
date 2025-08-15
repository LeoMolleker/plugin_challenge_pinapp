package com.example.comments_plugin.domain.repositories

import com.example.comments_plugin.domain.entities.Comment


interface CommentRepository {
    suspend fun getComments(postId: Int): List<Comment>
}