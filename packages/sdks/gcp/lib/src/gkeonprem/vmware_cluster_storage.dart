// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VMwareClusterStorage({
  /// Whether or not to deploy vSphere CSI components in the VMware User Cluster.
  /// Enabled by default.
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
