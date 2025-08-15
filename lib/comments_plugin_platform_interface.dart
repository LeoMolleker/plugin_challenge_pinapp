import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'comments_plugin_method_channel.dart';

abstract class CommentsPluginPlatform extends PlatformInterface {
  /// Constructs a CommentsPluginPlatform.
  CommentsPluginPlatform() : super(token: _token);

  static final Object _token = Object();

  static CommentsPluginPlatform _instance = MethodChannelCommentsPlugin();

  /// The default instance of [CommentsPluginPlatform] to use.
  ///
  /// Defaults to [MethodChannelCommentsPlugin].
  static CommentsPluginPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [CommentsPluginPlatform] when
  /// they register themselves.
  static set instance(CommentsPluginPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }

  Future<List<dynamic>?> getPostsComments(int id) {
    throw UnimplementedError('getPostsComments() has not been implemented.');
  }
}
