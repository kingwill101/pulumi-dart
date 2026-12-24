// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInstanceMachineConfig({
  /// The number of CPUs in the VM instance. For read pool instances, this
  /// value is applied to the instances in the pool and is not replaced by
  /// a fixed default.
  required final pulumi.Input<int> cpuCount,

  /// Machine type of the VM instance.
  /// E.g. "n2-highmem-4", "n2-highmem-8", "c4a-highmem-4-lssd".
  /// 'cpu_count' must match the number of vCPUs in the machine type.
  required final pulumi.Input<String> machineType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cpuCount': cpuCount, 'machineType': machineType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpuCount: pulumi.decodeInput(map['cpuCount'], pulumi.decodeInt),
      machineType: pulumi.decodeInput(map['machineType'], pulumi.decodeString),
    );
  }
}
