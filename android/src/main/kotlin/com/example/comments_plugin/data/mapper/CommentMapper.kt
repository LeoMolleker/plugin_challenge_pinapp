package com.example.comments_plugin.data.mapper

import com.example.comments_plugin.data.dtos.CommentDto
import com.example.comments_plugin.domain.entities.Comment


fun CommentDto.toDomain(): Comment {
    return Comment(
        postId = this.postId,
        id = this.id,
        name = this.name,
        email = this.email,
        body = this.body,
    )
}