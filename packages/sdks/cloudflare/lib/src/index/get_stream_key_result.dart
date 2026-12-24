// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getStreamKey.
class const GetStreamKeyResult({
  /// Identifier.
  final String? accountId,

  /// The date and time a signing key was created.
  final String? created,

  /// Identifier.
  final String? id,

  /// The unique identifier for the signing key. Set it to select a key of the account. When it is not set, the account's only key is used. It is required when the account has several keys, since none is preferred.
  final String? keyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'created': ?created,
      'id': ?id,
      'keyId': ?keyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      created: pulumi.decodeOptional(map['created'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      keyId: pulumi.decodeOptional(map['keyId'], pulumi.decodeString),
    );
  }
}
