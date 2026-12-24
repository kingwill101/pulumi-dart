// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// GPUSharingConfig represents the GPU sharing configuration for Hardware Accelerators.
class const GPUSharingConfigResponseContainerV1beta1({
  /// The type of GPU sharing strategy to enable on the GPU node.
  required final pulumi.Input<String> gpuSharingStrategy,

  /// The max number of containers that can share a physical GPU.
  required final pulumi.Input<String> maxSharedClientsPerGpu,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gpuSharingStrategy': gpuSharingStrategy,
      'maxSharedClientsPerGpu': maxSharedClientsPerGpu,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gpuSharingStrategy: pulumi.decodeInput(
        map['gpuSharingStrategy'],
        pulumi.decodeString,
      ),
      maxSharedClientsPerGpu: pulumi.decodeInput(
        map['maxSharedClientsPerGpu'],
        pulumi.decodeString,
      ),
    );
  }
}
