// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getCredentials.
class const GetCredentialsResult({
  final String? authorizationToken,
  final String? expiresAt,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? password,
  final String? proxyEndpoint,
  final String? registryId,
  final String? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationToken': ?authorizationToken,
      'expiresAt': ?expiresAt,
      'id': ?id,
      'password': ?password,
      'proxyEndpoint': ?proxyEndpoint,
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
      registryId: pulumi.decodeOptional(map['registryId'], pulumi.decodeString),
      userName: pulumi.decodeOptional(map['userName'], pulumi.decodeString),
    );
  }
}
