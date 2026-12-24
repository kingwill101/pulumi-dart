// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Cloud Capacity model
class const CloudCapacityResponse({
  /// CPUCount specifies the maximum number of CPUs that can be allocated in the cloud.
  final pulumi.Input<double?>? cpuCount,

  /// MemoryMB specifies a memory usage limit in megabytes.
  final pulumi.Input<double?>? memoryMB,

  /// VMCount gives the max number of VMs that can be deployed in the cloud.
  final pulumi.Input<double?>? vmCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpuCount': ?cpuCount,
      'memoryMB': ?memoryMB,
      'vmCount': ?vmCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpuCount: pulumi.decodeOptionalInput(
        map['cpuCount'],
        pulumi.decodeNumber,
      ),
      memoryMB: pulumi.decodeOptionalInput(
        map['memoryMB'],
        pulumi.decodeNumber,
      ),
      vmCount: pulumi.decodeOptionalInput(map['vmCount'], pulumi.decodeNumber),
    );
  }
}
