// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// MachineConfig describes the configuration of a machine.
class const MachineConfigAlloydbV1alpha({
  /// The number of CPU's in the VM instance.
  final pulumi.Input<int?>? cpuCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cpuCount': ?cpuCount};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpuCount: pulumi.decodeOptionalInput(map['cpuCount'], pulumi.decodeInt),
    );
  }
}
