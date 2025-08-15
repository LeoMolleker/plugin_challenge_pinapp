package com.example.comments_plugin.data.services

import com.example.comments_plugin.data.dtos.CommentDto
import retrofit2.http.GET
import retrofit2.Call
import retrofit2.http.Query

interface CommentApiService {

    @GET("/comments")
    fun getComments(@Query("postId") postId: Int): Call<List<CommentDto>>;
}