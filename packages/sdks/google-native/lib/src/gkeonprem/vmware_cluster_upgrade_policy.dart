// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// VmwareClusterUpgradePolicy defines the cluster upgrade policy.
class const VmwareClusterUpgradePolicy({
  /// Controls whether the upgrade applies to the control plane only.
  final pulumi.Input<bool?>? controlPlaneOnly,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'controlPlaneOnly': ?controlPlaneOnly};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      controlPlaneOnly: pulumi.decodeOptionalInput(
        map['controlPlaneOnly'],
        pulumi.decodeBool,
      ),
    );
  }
}
