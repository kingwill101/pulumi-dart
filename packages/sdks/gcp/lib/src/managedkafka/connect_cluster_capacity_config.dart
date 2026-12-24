// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectClusterCapacityConfig({
  /// The memory to provision for the cluster in bytes. The CPU:memory ratio (vCPU:GiB) must be between 1:1 and 1:8. Minimum: 3221225472 (3 GiB).
  required final pulumi.Input<String> memoryBytes,

  /// The number of vCPUs to provision for the cluster. The minimum is 3.
  required final pulumi.Input<String> vcpuCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'memoryBytes': memoryBytes,
      'vcpuCount': vcpuCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      memoryBytes: pulumi.decodeInput(map['memoryBytes'], pulumi.decodeString),
      vcpuCount: pulumi.decodeInput(map['vcpuCount'], pulumi.decodeString),
    );
  }
}
