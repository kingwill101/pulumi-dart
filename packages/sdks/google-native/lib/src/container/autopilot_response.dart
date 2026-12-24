// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workload_policy_config_response.dart';

/// Autopilot is the configuration for Autopilot settings on the cluster.
class const AutopilotResponse({
  /// Enable Autopilot
  required final pulumi.Input<bool> enabled,

  /// Workload policy configuration for Autopilot.
  required final pulumi.Input<WorkloadPolicyConfigResponse>
  workloadPolicyConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'workloadPolicyConfig':
          pulumi.Input.mapInputValue<
            WorkloadPolicyConfigResponse,
            Map<String, dynamic>
          >(workloadPolicyConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      workloadPolicyConfig: pulumi.decodeObjectInput(
        map['workloadPolicyConfig'],
        WorkloadPolicyConfigResponse.fromMap,
      ),
    );
  }
}
