package com.example.comments_plugin.data.data_sources.implementations

import com.example.comments_plugin.data.data_sources.interfaces.CommentRemoteDataSource
import com.example.comments_plugin.data.dtos.CommentDto
import com.example.comments_plugin.data.services.CommentApiService

class CommentRemoteDataSourceImpl(private val apiService: CommentApiService) :
    CommentRemoteDataSource {
    override suspend fun getComments(postId: Int): List<CommentDto> {
        return apiService.getComments(postId).execute().body()!!;
    }
}