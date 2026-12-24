// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustCwsBasicAuthSecretsResult({
  required final pulumi.Input<String> createdAt,

  /// Optional RFC 3339 expiration time. Omit for no expiration.
  required final pulumi.Input<String> expiresAt,

  /// Server-assigned UUID
  required final pulumi.Input<String> id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'expiresAt': expiresAt,
      'id': id,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      expiresAt: pulumi.decodeInput(map['expiresAt'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
    );
  }
}
