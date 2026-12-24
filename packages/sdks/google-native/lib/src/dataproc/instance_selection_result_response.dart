// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines a mapping from machine types to the number of VMs that are created with each machine type.
class const InstanceSelectionResultResponse({
  /// Full machine-type names, e.g. "n1-standard-16".
  required final pulumi.Input<String> machineType,

  /// Number of VM provisioned with the machine_type.
  required final pulumi.Input<int> vmCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'machineType': machineType, 'vmCount': vmCount};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      machineType: pulumi.decodeInput(map['machineType'], pulumi.decodeString),
      vmCount: pulumi.decodeInput(map['vmCount'], pulumi.decodeInt),
    );
  }
}
