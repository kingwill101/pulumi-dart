// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterNodePoolNodeConfigGuestAcceleratorGpuSharingConfig({
  /// The type of GPU sharing strategy to enable on the GPU node. Possible values are described in the API package (https://pkg.go.dev/google.golang.org/api/container/v1#GPUSharingConfig)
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
