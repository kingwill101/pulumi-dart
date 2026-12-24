// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAccountIdToken.
class const GetAccountIdTokenResult({
  final List<String>? delegates,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The `idToken` representing the new generated identity.
  final String? idToken,
  final bool? includeEmail,
  final String? targetAudience,
  final String? targetServiceAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'delegates': ?delegates,
      'id': ?id,
      'idToken': ?idToken,
      'includeEmail': ?includeEmail,
      'targetAudience': ?targetAudience,
      'targetServiceAccount': ?targetServiceAccount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      delegates: pulumi.decodeOptional(
        map['delegates'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      idToken: pulumi.decodeOptional(map['idToken'], pulumi.decodeString),
      includeEmail: pulumi.decodeOptional(
        map['includeEmail'],
        pulumi.decodeBool,
      ),
      targetAudience: pulumi.decodeOptional(
        map['targetAudience'],
        pulumi.decodeString,
      ),
      targetServiceAccount: pulumi.decodeOptional(
        map['targetServiceAccount'],
        pulumi.decodeString,
      ),
    );
  }
}
