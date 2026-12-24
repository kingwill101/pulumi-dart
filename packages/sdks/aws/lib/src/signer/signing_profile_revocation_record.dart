// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SigningProfileRevocationRecord({
  /// The time when revocation becomes effective.
  final pulumi.Input<String?>? revocationEffectiveFrom,

  /// The time when the signing profile was revoked.
  final pulumi.Input<String?>? revokedAt,

  /// The identity of the revoker.
  final pulumi.Input<String?>? revokedBy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'revocationEffectiveFrom': ?revocationEffectiveFrom,
      'revokedAt': ?revokedAt,
      'revokedBy': ?revokedBy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      revocationEffectiveFrom: pulumi.decodeOptionalInput(
        map['revocationEffectiveFrom'],
        pulumi.decodeString,
      ),
      revokedAt: pulumi.decodeOptionalInput(
        map['revokedAt'],
        pulumi.decodeString,
      ),
      revokedBy: pulumi.decodeOptionalInput(
        map['revokedBy'],
        pulumi.decodeString,
      ),
    );
  }
}
