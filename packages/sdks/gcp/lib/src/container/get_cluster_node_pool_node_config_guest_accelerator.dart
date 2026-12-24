// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_node_pool_node_config_guest_accelerator_gpu_driver_installation_config.dart';
import 'get_cluster_node_pool_node_config_guest_accelerator_gpu_sharing_config.dart';

class const GetClusterNodePoolNodeConfigGuestAccelerator({
  /// The number of the accelerator cards exposed to an instance.
  required final pulumi.Input<int> count,

  /// Configuration for auto installation of GPU driver.
  required final pulumi.Input<
    List<
      GetClusterNodePoolNodeConfigGuestAcceleratorGpuDriverInstallationConfig
    >
  >
  gpuDriverInstallationConfigs,

  /// Size of partitions to create on the GPU. Valid values are described in the NVIDIA mig user guide (https://docs.nvidia.com/datacenter/tesla/mig-user-guide/#partitioning)
  required final pulumi.Input<String> gpuPartitionSize,

  /// Configuration for GPU sharing.
  required final pulumi.Input<
    List<GetClusterNodePoolNodeConfigGuestAcceleratorGpuSharingConfig>
  >
  gpuSharingConfigs,

  /// The accelerator type resource name.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': count,
      'gpuDriverInstallationConfigs':
          pulumi.Input.mapInputValue<
            List<
              GetClusterNodePoolNodeConfigGuestAcceleratorGpuDriverInstallationConfig
            >,
            List<Map<String, dynamic>>
          >(
            gpuDriverInstallationConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolNodeConfigGuestAcceleratorGpuDriverInstallationConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'gpuPartitionSize': gpuPartitionSize,
      'gpuSharingConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterNodePoolNodeConfigGuestAcceleratorGpuSharingConfig>,
            List<Map<String, dynamic>>
          >(
            gpuSharingConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolNodeConfigGuestAcceleratorGpuSharingConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeInput(map['count'], pulumi.decodeInt),
      gpuDriverInstallationConfigs: pulumi.decodeInput(
        map['gpuDriverInstallationConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolNodeConfigGuestAcceleratorGpuDriverInstallationConfig
              .fromMap,
        ),
      ),
      gpuPartitionSize: pulumi.decodeInput(
        map['gpuPartitionSize'],
        pulumi.decodeString,
      ),
      gpuSharingConfigs: pulumi.decodeInput(
        map['gpuSharingConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolNodeConfigGuestAcceleratorGpuSharingConfig.fromMap,
        ),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
