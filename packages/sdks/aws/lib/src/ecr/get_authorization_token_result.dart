// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAuthorizationToken.
class const GetAuthorizationTokenResult({
  /// Temporary IAM authentication credentials to access the ECR repository encoded in base64 in the form of `user_name:password`.
  final String? authorizationToken,

  /// Time in UTC RFC3339 format when the authorization token expires.
  final String? expiresAt,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Password decoded from the authorization token.
  final String? password,

  /// Registry URL to use in the docker login command.
  final String? proxyEndpoint,
  final String? region,
  final String? registryId,

  /// User name decoded from the authorization token.
  final String? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationToken': ?authorizationToken,
      'expiresAt': ?expiresAt,
      'id': ?id,
      'password': ?password,
      'proxyEndpoint': ?proxyEndpoint,
      'region': ?region,
      'registryId': ?registryId,
      'userName': ?userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationToken: pulumi.decodeOptional(
        map['authorizationToken'],
        pulumi.decodeString,
      ),
      expiresAt: pulumi.decodeOptional(map['expiresAt'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      password: pulumi.decodeOptional(map['password'], pulumi.decodeString),
      proxyEndpoint: pulumi.decodeOptional(
        map['proxyEndpoint'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      registryId: pulumi.decodeOptional(map['registryId'], pulumi.decodeString),
      userName: pulumi.decodeOptional(map['userName'], pulumi.decodeString),
    );
  }
}
