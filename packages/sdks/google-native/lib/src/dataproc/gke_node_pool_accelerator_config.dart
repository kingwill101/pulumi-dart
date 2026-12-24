// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A GkeNodeConfigAcceleratorConfig represents a Hardware Accelerator request for a node pool.
class const GkeNodePoolAcceleratorConfig({
  /// The number of accelerator cards exposed to an instance.
  final pulumi.Input<String?>? acceleratorCount,

  /// The accelerator type resource namename (see GPUs on Compute Engine).
  final pulumi.Input<String?>? acceleratorType,

  /// Size of partitions to create on the GPU. Valid values are described in the NVIDIA mig user guide (https://docs.nvidia.com/datacenter/tesla/mig-user-guide/#partitioning).
  final pulumi.Input<String?>? gpuPartitionSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorCount': ?acceleratorCount,
      'acceleratorType': ?acceleratorType,
      'gpuPartitionSize': ?gpuPartitionSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratorCount: pulumi.decodeOptionalInput(
        map['acceleratorCount'],
        pulumi.decodeString,
      ),
      acceleratorType: pulumi.decodeOptionalInput(
        map['acceleratorType'],
        pulumi.decodeString,
      ),
      gpuPartitionSize: pulumi.decodeOptionalInput(
        map['gpuPartitionSize'],
        pulumi.decodeString,
      ),
    );
  }
}
