// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getToken.
class const GetTokenResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? identifier,

  /// The generated token for use in subsequent verification steps.
  final String? token,
  final String? type,
  final String? verificationMethod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'identifier': ?identifier,
      'token': ?token,
      'type': ?type,
      'verificationMethod': ?verificationMethod,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identifier: pulumi.decodeOptional(map['identifier'], pulumi.decodeString),
      token: pulumi.decodeOptional(map['token'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      verificationMethod: pulumi.decodeOptional(
        map['verificationMethod'],
        pulumi.decodeString,
      ),
    );
  }
}
