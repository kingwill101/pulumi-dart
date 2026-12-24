// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectionLockConfig({
  /// Indicates whether or not the connection is locked.
  required final pulumi.Input<bool> locked,

  /// Describes why a connection is locked.
  final pulumi.Input<String?>? reason,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'locked': locked, 'reason': ?reason};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      locked: pulumi.decodeInput(map['locked'], pulumi.decodeBool),
      reason: pulumi.decodeOptionalInput(map['reason'], pulumi.decodeString),
    );
  }
}
