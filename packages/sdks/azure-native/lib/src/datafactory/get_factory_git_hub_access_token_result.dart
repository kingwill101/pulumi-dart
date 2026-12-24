// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getFactoryGitHubAccessToken.
class const GetFactoryGitHubAccessTokenResult({
  /// GitHub access token.
  final String? gitHubAccessToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'gitHubAccessToken': ?gitHubAccessToken};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gitHubAccessToken: pulumi.decodeOptional(
        map['gitHubAccessToken'],
        pulumi.decodeString,
      ),
    );
  }
}
