package com.example.comments_plugin.data.data_sources.interfaces

import com.example.comments_plugin.data.dtos.CommentDto

interface CommentRemoteDataSource {
    suspend fun getComments(postId: Int): List<CommentDto>
}