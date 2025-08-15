package com.example.comments_plugin.di

import com.example.comments_plugin.data.data_sources.implementations.CommentRemoteDataSourceImpl
import com.example.comments_plugin.data.data_sources.interfaces.CommentRemoteDataSource
import com.example.comments_plugin.data.repositories.CommentRepositoryImpl
import com.example.comments_plugin.data.services.CommentApiService
import com.example.comments_plugin.domain.repositories.CommentRepository
import com.example.comments_plugin.domain.use_cases.GetCommentsUseCase
import org.koin.dsl.module
import retrofit2.Retrofit
import retrofit2.converter.gson.GsonConverterFactory


val dataModule = module {
    single {
        Retrofit.Builder().baseUrl("https://jsonplaceholder.typicode.com/")
            .addConverterFactory(GsonConverterFactory.create())
            .build()
    }
    single { get<Retrofit>().create(CommentApiService::class.java) }
    single<CommentRemoteDataSource> { CommentRemoteDataSourceImpl(get()) }
    single<CommentRepository> { CommentRepositoryImpl(get()) }
}

val domainModule = module {
    single<GetCommentsUseCase> { GetCommentsUseCase(get()) }


}