package com.example.comments_plugin.data.repositories

import com.example.comments_plugin.data.data_sources.interfaces.CommentRemoteDataSource
import com.example.comments_plugin.data.mapper.toDomain
import com.example.comments_plugin.domain.entities.Comment
import com.example.comments_plugin.domain.repositories.CommentRepository


class CommentRepositoryImpl(private val remoteDataSource: CommentRemoteDataSource) :
    CommentRepository {
    override suspend fun getComments(postId: Int): List<Comment> {
        val comments = remoteDataSource.getComments(postId)

        return comments.map { it.toDomain() }
    }
}
