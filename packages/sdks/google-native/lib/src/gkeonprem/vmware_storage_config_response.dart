// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies vSphere CSI components deployment config in the VMware user cluster.
class const VmwareStorageConfigResponse({
  /// Whether or not to deploy vSphere CSI components in the VMware user cluster. Enabled by default.
  required final pulumi.Input<bool> vsphereCsiDisabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'vsphereCsiDisabled': vsphereCsiDisabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vsphereCsiDisabled: pulumi.decodeInput(
        map['vsphereCsiDisabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
