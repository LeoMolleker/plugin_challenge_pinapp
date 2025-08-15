
import 'comments_plugin_platform_interface.dart';

class CommentsPlugin {
  Future<String?> getPlatformVersion() {
    return CommentsPluginPlatform.instance.getPlatformVersion();
  }

  Future<List<dynamic>?> getPostsComments(int id) async {
    final comments = await CommentsPluginPlatform.instance.getPostsComments(id);
    print(comments);
    return comments;
  }
}
