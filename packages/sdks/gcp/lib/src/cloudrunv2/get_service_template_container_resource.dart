// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServiceTemplateContainerResource({
  /// Determines whether CPU is only allocated during requests. True by default if the parent 'resources' field is not set. However, if
  /// 'resources' is set, this field must be explicitly set to true to preserve the default behavior.
  required final pulumi.Input<bool> cpuIdle,

  /// Only memory, CPU, and nvidia.com/gpu are supported. Use key 'cpu' for CPU limit, 'memory' for memory limit, 'nvidia.com/gpu' for gpu limit. Note: The only supported values for CPU are '1', '2', '4', '6' and '8'. Setting 4 CPU requires at least 2Gi of memory, setting 6 or more CPU requires at least 4Gi of memory. The values of the map is string form of the 'quantity' k8s type: https://github.com/kubernetes/kubernetes/blob/master/staging/src/k8s.io/apimachinery/pkg/api/resource/quantity.go
  required final pulumi.Input<Map<String, String>> limits,

  /// Determines whether CPU should be boosted on startup of a new container instance above the requested CPU threshold, this can help reduce cold-start latency.
  required final pulumi.Input<bool> startupCpuBoost,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpuIdle': cpuIdle,
      'limits': limits,
      'startupCpuBoost': startupCpuBoost,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpuIdle: pulumi.decodeInput(map['cpuIdle'], pulumi.decodeBool),
      limits: pulumi.decodeInput(
        map['limits'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      startupCpuBoost: pulumi.decodeInput(
        map['startupCpuBoost'],
        pulumi.decodeBool,
      ),
    );
  }
}
