// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents auto resizing configurations for the VMware user cluster.
class const VmwareAutoResizeConfigResponse({
  /// Whether to enable controle plane node auto resizing.
  required final pulumi.Input<bool> enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': enabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool));
  }
}
