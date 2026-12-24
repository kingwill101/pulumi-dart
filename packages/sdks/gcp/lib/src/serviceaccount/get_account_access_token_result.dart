// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAccountAccessToken.
class const GetAccountAccessTokenResult({
  /// The `accessToken` representing the new generated identity.
  final String? accessToken,
  final List<String>? delegates,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? lifetime,
  final List<String>? scopes,
  final String? targetServiceAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessToken': ?accessToken,
      'delegates': ?delegates,
      'id': ?id,
      'lifetime': ?lifetime,
      'scopes': ?scopes,
      'targetServiceAccount': ?targetServiceAccount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessToken: pulumi.decodeOptional(
        map['accessToken'],
        pulumi.decodeString,
      ),
      delegates: pulumi.decodeOptional(
        map['delegates'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lifetime: pulumi.decodeOptional(map['lifetime'], pulumi.decodeString),
      scopes: pulumi.decodeOptional(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      targetServiceAccount: pulumi.decodeOptional(
        map['targetServiceAccount'],
        pulumi.decodeString,
      ),
    );
  }
}
