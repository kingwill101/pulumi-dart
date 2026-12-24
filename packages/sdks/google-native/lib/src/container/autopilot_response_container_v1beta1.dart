// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'autopilot_conversion_status_response.dart';
import 'workload_policy_config_response_container_v1beta1.dart';

/// Autopilot is the configuration for Autopilot settings on the cluster.
class const AutopilotResponseContainerV1beta1({
  /// ConversionStatus shows conversion status.
  required final pulumi.Input<AutopilotConversionStatusResponse>
  conversionStatus,

  /// Enable Autopilot
  required final pulumi.Input<bool> enabled,

  /// Workload policy configuration for Autopilot.
  required final pulumi.Input<WorkloadPolicyConfigResponseContainerV1beta1>
  workloadPolicyConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conversionStatus':
          pulumi.Input.mapInputValue<
            AutopilotConversionStatusResponse,
            Map<String, dynamic>
          >(conversionStatus, (value) => value.toMap()),
      'enabled': enabled,
      'workloadPolicyConfig':
          pulumi.Input.mapInputValue<
            WorkloadPolicyConfigResponseContainerV1beta1,
            Map<String, dynamic>
          >(workloadPolicyConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conversionStatus: pulumi.decodeObjectInput(
        map['conversionStatus'],
        AutopilotConversionStatusResponse.fromMap,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      workloadPolicyConfig: pulumi.decodeObjectInput(
        map['workloadPolicyConfig'],
        WorkloadPolicyConfigResponseContainerV1beta1.fromMap,
      ),
    );
  }
}
