// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listAuthorizationServerSecrets.
class const ListAuthorizationServerSecretsResult({
  /// oAuth Authorization Server Secrets.
  final String? clientSecret,

  /// Can be optionally specified when resource owner password grant type is supported by this authorization server. Default resource owner password.
  final String? resourceOwnerPassword,

  /// Can be optionally specified when resource owner password grant type is supported by this authorization server. Default resource owner username.
  final String? resourceOwnerUsername,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientSecret': ?clientSecret,
      'resourceOwnerPassword': ?resourceOwnerPassword,
      'resourceOwnerUsername': ?resourceOwnerUsername,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientSecret: pulumi.decodeOptional(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      resourceOwnerPassword: pulumi.decodeOptional(
        map['resourceOwnerPassword'],
        pulumi.decodeString,
      ),
      resourceOwnerUsername: pulumi.decodeOptional(
        map['resourceOwnerUsername'],
        pulumi.decodeString,
      ),
    );
  }
}
