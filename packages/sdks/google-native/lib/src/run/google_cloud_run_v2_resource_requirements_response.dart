// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ResourceRequirements describes the compute resource requirements.
class const GoogleCloudRunV2ResourceRequirementsResponse({
  /// Determines whether CPU should be throttled or not outside of requests.
  required final pulumi.Input<bool> cpuIdle,

  /// Only ´memory´ and 'cpu' are supported. Notes: * The only supported values for CPU are '1', '2', '4', and '8'. Setting 4 CPU requires at least 2Gi of memory. For more information, go to https://cloud.google.com/run/docs/configuring/cpu. * For supported 'memory' values and syntax, go to https://cloud.google.com/run/docs/configuring/memory-limits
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
