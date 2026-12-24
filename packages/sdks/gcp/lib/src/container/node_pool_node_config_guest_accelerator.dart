// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_pool_node_config_guest_accelerator_gpu_driver_installation_config.dart';
import 'node_pool_node_config_guest_accelerator_gpu_sharing_config.dart';

class const NodePoolNodeConfigGuestAccelerator({
  /// The number of the accelerator cards exposed to an instance.
  required final pulumi.Input<int> count,

  /// Configuration for auto installation of GPU driver.
  final pulumi.Input<
    NodePoolNodeConfigGuestAcceleratorGpuDriverInstallationConfig?
  >?
  gpuDriverInstallationConfig,

  /// Size of partitions to create on the GPU. Valid values are described in the NVIDIA mig user guide (https://docs.nvidia.com/datacenter/tesla/mig-user-guide/#partitioning)
  final pulumi.Input<String?>? gpuPartitionSize,

  /// Configuration for GPU sharing.
  final pulumi.Input<NodePoolNodeConfigGuestAcceleratorGpuSharingConfig?>?
  gpuSharingConfig,

  /// The accelerator type resource name.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': count,
      'gpuDriverInstallationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            NodePoolNodeConfigGuestAcceleratorGpuDriverInstallationConfig,
            Map<String, dynamic>
          >(gpuDriverInstallationConfig, (value) => value.toMap()),
      'gpuPartitionSize': ?gpuPartitionSize,
      'gpuSharingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            NodePoolNodeConfigGuestAcceleratorGpuSharingConfig,
            Map<String, dynamic>
          >(gpuSharingConfig, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeInput(map['count'], pulumi.decodeInt),
      gpuDriverInstallationConfig: pulumi.decodeOptionalObjectInput(
        map['gpuDriverInstallationConfig'],
        NodePoolNodeConfigGuestAcceleratorGpuDriverInstallationConfig.fromMap,
      ),
      gpuPartitionSize: pulumi.decodeOptionalInput(
        map['gpuPartitionSize'],
        pulumi.decodeString,
      ),
      gpuSharingConfig: pulumi.decodeOptionalObjectInput(
        map['gpuSharingConfig'],
        NodePoolNodeConfigGuestAcceleratorGpuSharingConfig.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
