// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FirewallPolicyIntrusionDetectionSignatureOverride({
  /// 12-digit number (id) which identifies your signature.
  final pulumi.Input<String?>? id,

  /// state can be any of `Off`, `Alert` or `Deny`.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id, 'state': ?state};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
