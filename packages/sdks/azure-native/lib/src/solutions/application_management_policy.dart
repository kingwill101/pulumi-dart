// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Managed application management policy.
class const ApplicationManagementPolicy({
  /// The managed application management mode.
  final pulumi.Input<dynamic>? mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'mode': ?mode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeOptionalInput(map['mode'], (value) => value),
    );
  }
}
