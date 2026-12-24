// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustAccessCustomPageWarning({
  /// Human-readable description of the finding.
  final pulumi.Input<String?>? message,

  /// Optional pointer to the part of the template the finding refers to.
  final pulumi.Input<String?>? ref,

  /// The validation tier that produced the finding (e.g. html, liquid).
  final pulumi.Input<String?>? tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'message': ?message, 'ref': ?ref, 'tier': ?tier};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      ref: pulumi.decodeOptionalInput(map['ref'], pulumi.decodeString),
      tier: pulumi.decodeOptionalInput(map['tier'], pulumi.decodeString),
    );
  }
}
