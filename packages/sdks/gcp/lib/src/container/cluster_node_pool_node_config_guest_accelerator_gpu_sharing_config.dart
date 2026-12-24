// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterNodePoolNodeConfigGuestAcceleratorGpuSharingConfig({
  /// The type of GPU sharing strategy to enable on the GPU node.
  /// Accepted values are:
  /// * `"TIME_SHARING"`: Allow multiple containers to have [time-shared](https://cloud.google.com/kubernetes-engine/docs/concepts/timesharing-gpus) access to a single GPU device.
  /// * `"MPS"`: Enable co-operative multi-process CUDA workloads to run concurrently on a single GPU device with [MPS](https://cloud.google.com/kubernetes-engine/docs/how-to/nvidia-mps-gpus)
  required final pulumi.Input<String> gpuSharingStrategy,

  /// The maximum number of containers that can share a GPU.
  required final pulumi.Input<int> maxSharedClientsPerGpu,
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
        pulumi.decodeInt,
      ),
    );
  }
}
