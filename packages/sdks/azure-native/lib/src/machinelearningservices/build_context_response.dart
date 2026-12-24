// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration settings for Docker build context
class BuildContextResponse {
  /// [Required] URI of the Docker build context used to build the image. Supports blob URIs on environment creation and may return blob or Git URIs.
  /// &lt;seealso href="https://docs.docker.com/engine/reference/commandline/build/#extended-description" /&gt;
  final pulumi.Input<String> contextUri;

  /// Path to the Dockerfile in the build context.
  /// &lt;seealso href="https://docs.docker.com/engine/reference/builder/" /&gt;
  final pulumi.Input<String?>? dockerfilePath;

  /// Creates a new [BuildContextResponse].
  /// [contextUri] [Required] URI of the Docker build context used to build the image. Supports blob URIs on environment creation and may return blob or Git URIs.
  /// [dockerfilePath] Path to the Dockerfile in the build context.
  new({required this.contextUri, pulumi.Input<String?>? dockerfilePath})
    : dockerfilePath = dockerfilePath ?? pulumi.Input.fromValue('Dockerfile');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contextUri': contextUri,
      'dockerfilePath': ?dockerfilePath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contextUri: pulumi.decodeInput(map['contextUri'], pulumi.decodeString),
      dockerfilePath: pulumi.decodeOptionalInput(
        map['dockerfilePath'],
        pulumi.decodeString,
      ),
    );
  }
}
