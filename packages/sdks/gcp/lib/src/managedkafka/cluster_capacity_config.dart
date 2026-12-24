// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterCapacityConfig({
  /// The memory to provision for the cluster in bytes. The value must be between 1 GiB and 8 GiB per vCPU. Ex. 1024Mi, 4Gi.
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
