// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gpudriver_installation_config_response_container_v1beta1.dart';
import 'gpusharing_config_response_container_v1beta1.dart';

/// AcceleratorConfig represents a Hardware Accelerator request.
class const AcceleratorConfigResponseContainerV1beta1({
  /// The number of the accelerator cards exposed to an instance.
  required final pulumi.Input<String> acceleratorCount,

  /// The accelerator type resource name. List of supported accelerators [here](https://cloud.google.com/compute/docs/gpus)
  required final pulumi.Input<String> acceleratorType,

  /// The configuration for auto installation of GPU driver.
  required final pulumi.Input<
    GPUDriverInstallationConfigResponseContainerV1beta1
  >
  gpuDriverInstallationConfig,

  /// Size of partitions to create on the GPU. Valid values are described in the NVIDIA [mig user guide](https://docs.nvidia.com/datacenter/tesla/mig-user-guide/#partitioning).
  required final pulumi.Input<String> gpuPartitionSize,

  /// The configuration for GPU sharing options.
  required final pulumi.Input<GPUSharingConfigResponseContainerV1beta1>
  gpuSharingConfig,

  /// The number of time-shared GPU resources to expose for each physical GPU.
  required final pulumi.Input<String> maxTimeSharedClientsPerGpu,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorCount': acceleratorCount,
      'acceleratorType': acceleratorType,
      'gpuDriverInstallationConfig':
          pulumi.Input.mapInputValue<
            GPUDriverInstallationConfigResponseContainerV1beta1,
            Map<String, dynamic>
          >(gpuDriverInstallationConfig, (value) => value.toMap()),
      'gpuPartitionSize': gpuPartitionSize,
      'gpuSharingConfig':
          pulumi.Input.mapInputValue<
            GPUSharingConfigResponseContainerV1beta1,
            Map<String, dynamic>
          >(gpuSharingConfig, (value) => value.toMap()),
      'maxTimeSharedClientsPerGpu': maxTimeSharedClientsPerGpu,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratorCount: pulumi.decodeInput(
        map['acceleratorCount'],
        pulumi.decodeString,
      ),
      acceleratorType: pulumi.decodeInput(
        map['acceleratorType'],
        pulumi.decodeString,
      ),
      gpuDriverInstallationConfig: pulumi.decodeObjectInput(
        map['gpuDriverInstallationConfig'],
        GPUDriverInstallationConfigResponseContainerV1beta1.fromMap,
      ),
      gpuPartitionSize: pulumi.decodeInput(
        map['gpuPartitionSize'],
        pulumi.decodeString,
      ),
      gpuSharingConfig: pulumi.decodeObjectInput(
        map['gpuSharingConfig'],
        GPUSharingConfigResponseContainerV1beta1.fromMap,
      ),
      maxTimeSharedClientsPerGpu: pulumi.decodeInput(
        map['maxTimeSharedClientsPerGpu'],
        pulumi.decodeString,
      ),
    );
  }
}
