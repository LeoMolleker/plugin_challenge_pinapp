import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'comments_plugin_platform_interface.dart';

/// An implementation of [CommentsPluginPlatform] that uses method channels.
class MethodChannelCommentsPlugin extends CommentsPluginPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('comments_plugin');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>(
      'getPlatformVersion',
    );
    return version;
  }

  @override
  Future<List<dynamic>?> getPostsComments(int id) async {
    final comments = await methodChannel.invokeMethod<List<dynamic>>(
      'getPostsComments',
      {'postId': id},
    );
    return comments;
  }
}
