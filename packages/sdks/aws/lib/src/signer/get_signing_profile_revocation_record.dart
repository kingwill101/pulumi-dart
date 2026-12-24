// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSigningProfileRevocationRecord({
  required final pulumi.Input<String> revocationEffectiveFrom,
  required final pulumi.Input<String> revokedAt,
  required final pulumi.Input<String> revokedBy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'revocationEffectiveFrom': revocationEffectiveFrom,
      'revokedAt': revokedAt,
      'revokedBy': revokedBy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      revocationEffectiveFrom: pulumi.decodeInput(
        map['revocationEffectiveFrom'],
        pulumi.decodeString,
      ),
      revokedAt: pulumi.decodeInput(map['revokedAt'], pulumi.decodeString),
      revokedBy: pulumi.decodeInput(map['revokedBy'], pulumi.decodeString),
    );
  }
}
