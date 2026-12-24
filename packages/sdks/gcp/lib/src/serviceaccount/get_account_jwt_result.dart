// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAccountJwt.
class const GetAccountJwtResult({
  final List<String>? delegates,
  final int? expiresIn,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The signed JWT containing the JWT Claims Set from the `payload`.
  final String? jwt,
  final String? payload,
  final String? targetServiceAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'delegates': ?delegates,
      'expiresIn': ?expiresIn,
      'id': ?id,
      'jwt': ?jwt,
      'payload': ?payload,
      'targetServiceAccount': ?targetServiceAccount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      delegates: pulumi.decodeOptional(
        map['delegates'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      expiresIn: pulumi.decodeOptional(map['expiresIn'], pulumi.decodeInt),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      jwt: pulumi.decodeOptional(map['jwt'], pulumi.decodeString),
      payload: pulumi.decodeOptional(map['payload'], pulumi.decodeString),
      targetServiceAccount: pulumi.decodeOptional(
        map['targetServiceAccount'],
        pulumi.decodeString,
      ),
    );
  }
}
