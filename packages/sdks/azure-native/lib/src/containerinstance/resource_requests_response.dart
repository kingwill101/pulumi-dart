// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gpu_resource_response.dart';

/// The resource requests.
class const ResourceRequestsResponse({
  /// The CPU request of this container instance.
  required final pulumi.Input<double> cpu,

  /// The GPU request of this container instance.
  final pulumi.Input<GpuResourceResponse?>? gpu,

  /// The memory request in GB of this container instance.
  required final pulumi.Input<double> memoryInGB,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpu': cpu,
      'gpu':
          ?pulumi.Input.mapOptionalInputValue<
            GpuResourceResponse,
            Map<String, dynamic>
          >(gpu, (value) => value.toMap()),
      'memoryInGB': memoryInGB,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpu: pulumi.decodeInput(map['cpu'], pulumi.decodeNumber),
      gpu: pulumi.decodeOptionalObjectInput(
        map['gpu'],
        GpuResourceResponse.fromMap,
      ),
      memoryInGB: pulumi.decodeInput(map['memoryInGB'], pulumi.decodeNumber),
    );
  }
}
