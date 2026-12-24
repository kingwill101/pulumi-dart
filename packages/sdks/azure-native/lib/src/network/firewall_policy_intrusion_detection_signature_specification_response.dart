// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Intrusion detection signatures specification states.
class const FirewallPolicyIntrusionDetectionSignatureSpecificationResponse({
  /// Signature id.
  final pulumi.Input<String?>? id,

  /// The signature state.
  final pulumi.Input<String?>? mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id, 'mode': ?mode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
    );
  }
}
