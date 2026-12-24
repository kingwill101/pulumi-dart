// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSigningJobRevocationRecord({
  required final pulumi.Input<String> reason,
  required final pulumi.Input<String> revokedAt,
  required final pulumi.Input<String> revokedBy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'reason': reason,
      'revokedAt': revokedAt,
      'revokedBy': revokedBy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      reason: pulumi.decodeInput(map['reason'], pulumi.decodeString),
      revokedAt: pulumi.decodeInput(map['revokedAt'], pulumi.decodeString),
      revokedBy: pulumi.decodeInput(map['revokedBy'], pulumi.decodeString),
    );
  }
}
