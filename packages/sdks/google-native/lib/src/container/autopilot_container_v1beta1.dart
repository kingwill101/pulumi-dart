// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workload_policy_config_container_v1beta1.dart';

/// Autopilot is the configuration for Autopilot settings on the cluster.
class const AutopilotContainerV1beta1({
  /// ConversionStatus shows conversion status.
  final pulumi.Input<Map<String, dynamic>?>? conversionStatus,

  /// Enable Autopilot
  final pulumi.Input<bool?>? enabled,

  /// Workload policy configuration for Autopilot.
  final pulumi.Input<WorkloadPolicyConfigContainerV1beta1?>?
  workloadPolicyConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conversionStatus': ?conversionStatus,
      'enabled': ?enabled,
      'workloadPolicyConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WorkloadPolicyConfigContainerV1beta1,
            Map<String, dynamic>
          >(workloadPolicyConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conversionStatus: pulumi.decodeOptionalInput(
        map['conversionStatus'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      workloadPolicyConfig: pulumi.decodeOptionalObjectInput(
        map['workloadPolicyConfig'],
        WorkloadPolicyConfigContainerV1beta1.fromMap,
      ),
    );
  }
}
