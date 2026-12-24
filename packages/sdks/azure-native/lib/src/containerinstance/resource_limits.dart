// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gpu_resource.dart';

/// The resource limits.
class const ResourceLimits({
  /// The CPU limit of this container instance.
  final pulumi.Input<double?>? cpu,

  /// The GPU limit of this container instance.
  final pulumi.Input<GpuResource?>? gpu,

  /// The memory limit in GB of this container instance.
  final pulumi.Input<double?>? memoryInGB,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpu': ?cpu,
      'gpu':
          ?pulumi.Input.mapOptionalInputValue<
            GpuResource,
            Map<String, dynamic>
          >(gpu, (value) => value.toMap()),
      'memoryInGB': ?memoryInGB,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpu: pulumi.decodeOptionalInput(map['cpu'], pulumi.decodeNumber),
      gpu: pulumi.decodeOptionalObjectInput(map['gpu'], GpuResource.fromMap),
      memoryInGB: pulumi.decodeOptionalInput(
        map['memoryInGB'],
        pulumi.decodeNumber,
      ),
    );
  }
}
