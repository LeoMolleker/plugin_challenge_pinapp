import 'package:flutter_test/flutter_test.dart';
import 'package:comments_plugin/comments_plugin.dart';
import 'package:comments_plugin/comments_plugin_platform_interface.dart';
import 'package:comments_plugin/comments_plugin_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockCommentsPluginPlatform
    with MockPlatformInterfaceMixin
    implements CommentsPluginPlatform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final CommentsPluginPlatform initialPlatform = CommentsPluginPlatform.instance;

  test('$MethodChannelCommentsPlugin is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelCommentsPlugin>());
  });

  test('getPlatformVersion', () async {
    CommentsPlugin commentsPlugin = CommentsPlugin();
    MockCommentsPluginPlatform fakePlatform = MockCommentsPluginPlatform();
    CommentsPluginPlatform.instance = fakePlatform;

    expect(await commentsPlugin.getPlatformVersion(), '42');
  });
}
