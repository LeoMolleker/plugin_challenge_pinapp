import Flutter
import UIKit

public class CommentsPlugin: NSObject, FlutterPlugin {
    private let getCommentsUseCase = assembler.resolver.resolve(GetCommentsUseCase.self)!
    
  public static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(name: "comments_plugin", binaryMessenger: registrar.messenger())
    let instance = CommentsPlugin()
    registrar.addMethodCallDelegate(instance, channel: channel)
  }

  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    switch call.method {
    case "getPlatformVersion":
      result("iOS " + UIDevice.current.systemVersion)
    case "getPostsComments":
        guard let args = call.arguments as? [String: Any],
            let postId = args["postId"] as? Int else {
                result(FlutterError(code: "INVALID_ARGUMENT", message: "Post ID is required and must be an Int", details: nil))
                return
            }
                    

        Task {
            do {
                let comments = try await getCommentsUseCase.callAsFunction(postId: postId)
                let commentsMap = comments.map { comment in
                    return [
                        "postId": comment.postId,
                        "id": comment.id,
                        "name": comment.name,
                        "email": comment.email,
                        "body": comment.body
                    ]
                }
                result(commentsMap)
                } catch {
                    result(FlutterError(code: "API_ERROR", message: error.localizedDescription, details: nil))
                }
            }
    default:
      result(FlutterMethodNotImplemented)
    }
  }
}
