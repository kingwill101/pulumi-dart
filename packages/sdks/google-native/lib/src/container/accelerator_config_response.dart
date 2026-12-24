// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gpudriver_installation_config_response.dart';
import 'gpusharing_config_response.dart';

/// AcceleratorConfig represents a Hardware Accelerator request.
class const AcceleratorConfigResponse({
  /// The number of the accelerator cards exposed to an instance.
  required final pulumi.Input<String> acceleratorCount,

  /// The accelerator type resource name. List of supported accelerators [here](https://cloud.google.com/compute/docs/gpus)
  required final pulumi.Input<String> acceleratorType,

  /// The configuration for auto installation of GPU driver.
  required final pulumi.Input<GPUDriverInstallationConfigResponse>
  gpuDriverInstallationConfig,

  /// Size of partitions to create on the GPU. Valid values are described in the NVIDIA [mig user guide](https://docs.nvidia.com/datacenter/tesla/mig-user-guide/#partitioning).
  required final pulumi.Input<String> gpuPartitionSize,

  /// The configuration for GPU sharing options.
  required final pulumi.Input<GPUSharingConfigResponse> gpuSharingConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorCount': acceleratorCount,
      'acceleratorType': acceleratorType,
      'gpuDriverInstallationConfig':
          pulumi.Input.mapInputValue<
            GPUDriverInstallationConfigResponse,
            Map<String, dynamic>
          >(gpuDriverInstallationConfig, (value) => value.toMap()),
      'gpuPartitionSize': gpuPartitionSize,
      'gpuSharingConfig':
          pulumi.Input.mapInputValue<
            GPUSharingConfigResponse,
            Map<String, dynamic>
          >(gpuSharingConfig, (value) => value.toMap()),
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
        GPUDriverInstallationConfigResponse.fromMap,
      ),
      gpuPartitionSize: pulumi.decodeInput(
        map['gpuPartitionSize'],
        pulumi.decodeString,
      ),
      gpuSharingConfig: pulumi.decodeObjectInput(
        map['gpuSharingConfig'],
        GPUSharingConfigResponse.fromMap,
      ),
    );
  }
}
