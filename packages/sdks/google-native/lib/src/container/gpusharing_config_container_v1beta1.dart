// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gpusharing_config_gpu_sharing_strategy_container_v1beta1.dart';

/// GPUSharingConfig represents the GPU sharing configuration for Hardware Accelerators.
class const GPUSharingConfigContainerV1beta1({
  /// The type of GPU sharing strategy to enable on the GPU node.
  final pulumi.Input<GPUSharingConfigGpuSharingStrategyContainerV1beta1?>?
  gpuSharingStrategy,

  /// The max number of containers that can share a physical GPU.
  final pulumi.Input<String?>? maxSharedClientsPerGpu,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gpuSharingStrategy':
          ?pulumi.Input.mapOptionalInputValue<
            GPUSharingConfigGpuSharingStrategyContainerV1beta1,
            String
          >(gpuSharingStrategy, (value) => value.wireValue),
      'maxSharedClientsPerGpu': ?maxSharedClientsPerGpu,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gpuSharingStrategy: pulumi.decodeEnumOptionalInput(
        map['gpuSharingStrategy'],
        GPUSharingConfigGpuSharingStrategyContainerV1beta1.fromValue,
      ),
      maxSharedClientsPerGpu: pulumi.decodeOptionalInput(
        map['maxSharedClientsPerGpu'],
        pulumi.decodeString,
      ),
    );
  }
}
