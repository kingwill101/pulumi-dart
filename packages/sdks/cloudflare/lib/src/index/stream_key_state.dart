// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering StreamKey resources.
class const StreamKeyState({
  /// Identifier.
  final pulumi.Input<String?>? accountId,

  /// The date and time a signing key was created.
  final pulumi.Input<String?>? created,

  /// The signing key in JWK format.
  final pulumi.Input<String?>? jwk,

  /// The unique identifier for the signing key.
  final pulumi.Input<String?>? keyId,

  /// The signing key in PEM format.
  final pulumi.Input<String?>? pem,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'created': ?created,
      'jwk': ?jwk,
      'keyId': ?keyId,
      'pem': ?pem,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      created: pulumi.decodeOptionalInput(map['created'], pulumi.decodeString),
      jwk: pulumi.decodeOptionalInput(map['jwk'], pulumi.decodeString),
      keyId: pulumi.decodeOptionalInput(map['keyId'], pulumi.decodeString),
      pem: pulumi.decodeOptionalInput(map['pem'], pulumi.decodeString),
    );
  }
}
