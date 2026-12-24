// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// MachineConfig describes the configuration of a machine.
class const MachineConfigResponseAlloydbV1alpha({
  /// The number of CPU's in the VM instance.
  required final pulumi.Input<int> cpuCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cpuCount': cpuCount};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpuCount: pulumi.decodeInput(map['cpuCount'], pulumi.decodeInt),
    );
  }
}
