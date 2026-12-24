// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SigningJobRevocationRecord({
  final pulumi.Input<String?>? reason,
  final pulumi.Input<String?>? revokedAt,
  final pulumi.Input<String?>? revokedBy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'reason': ?reason,
      'revokedAt': ?revokedAt,
      'revokedBy': ?revokedBy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      reason: pulumi.decodeOptionalInput(map['reason'], pulumi.decodeString),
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
