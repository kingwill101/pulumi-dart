// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workload_policy_config.dart';

/// Autopilot is the configuration for Autopilot settings on the cluster.
class const Autopilot({
  /// Enable Autopilot
  final pulumi.Input<bool?>? enabled,

  /// Workload policy configuration for Autopilot.
  final pulumi.Input<WorkloadPolicyConfig?>? workloadPolicyConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'workloadPolicyConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WorkloadPolicyConfig,
            Map<String, dynamic>
          >(workloadPolicyConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      workloadPolicyConfig: pulumi.decodeOptionalObjectInput(
        map['workloadPolicyConfig'],
        WorkloadPolicyConfig.fromMap,
      ),
    );
  }
}
