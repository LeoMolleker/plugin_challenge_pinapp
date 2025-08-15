package com.example.comments_plugin

import com.example.comments_plugin.domain.use_cases.GetCommentsUseCase
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.MethodChannel.MethodCallHandler
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.cancel
import kotlinx.coroutines.launch
import org.koin.core.component.KoinComponent
import org.koin.core.component.inject
import org.koin.core.context.startKoin
import org.koin.core.context.stopKoin
import com.example.comments_plugin.di.dataModule
import com.example.comments_plugin.di.domainModule

/** CommentsPlugin */
class CommentsPlugin : FlutterPlugin, MethodCallHandler, KoinComponent {
    /// The MethodChannel that will the communication between Flutter and native Android
    ///
    /// This local reference serves to register the plugin with the Flutter Engine and unregister it
    /// when the Flutter Engine is detached from the Activity
    private lateinit var channel: MethodChannel

    private val getCommentsUseCase: GetCommentsUseCase by inject()
    private var pluginScope: CoroutineScope? = null

    override fun onAttachedToEngine(flutterPluginBinding: FlutterPlugin.FlutterPluginBinding) {
        channel = MethodChannel(flutterPluginBinding.binaryMessenger, "comments_plugin")
        channel.setMethodCallHandler(this)
        startKoin { modules(dataModule, domainModule) }
        pluginScope = CoroutineScope(SupervisorJob() + Dispatchers.IO)
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "getPlatformVersion" -> {
                result.success("Android ${android.os.Build.VERSION.RELEASE}")
            }
            "getPostsComments" -> {
                val postId = call.argument<Int?>("postId");
                if (postId == null) {
                    result.error("INVALID_ARGUMENT", "postId is required", null)
                    return
                }
                pluginScope?.launch {
                    try {
                        val comments = getCommentsUseCase(postId)
                        val commentsMap = comments.map { comment ->
                            mapOf(
                                "postId" to comment.postId,
                                "id" to comment.id,
                                "name" to comment.name,
                                "email" to comment.email,
                                "body" to comment.body
                            )
                        }
                        result.success(commentsMap)
                    } catch (e: Exception) {
                        result.error("API_ERROR", e.message, e.stackTraceToString())
                    }
                }
            }
            else -> {
                result.notImplemented()
            }
        }
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel.setMethodCallHandler(null)
        pluginScope?.cancel()
        pluginScope = null

        stopKoin()
    }
}
