// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The GitHub action container configuration.
class const GitHubActionContainerConfigurationResponse({
  /// The image name for the build.
  final pulumi.Input<String?>? imageName,

  /// The password used to upload the image to the container registry.
  final pulumi.Input<String?>? password,

  /// The server URL for the container registry where the build will be hosted.
  final pulumi.Input<String?>? serverUrl,

  /// The username used to upload the image to the container registry.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'imageName': ?imageName,
      'password': ?password,
      'serverUrl': ?serverUrl,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imageName: pulumi.decodeOptionalInput(
        map['imageName'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      serverUrl: pulumi.decodeOptionalInput(
        map['serverUrl'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
