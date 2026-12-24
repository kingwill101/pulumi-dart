// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Compute role against which events will be raised.
class const RoleSinkInfoResponse({
  /// Compute role ID.
  required final pulumi.Input<String> roleId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'roleId': roleId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(roleId: pulumi.decodeInput(map['roleId'], pulumi.decodeString));
  }
}
