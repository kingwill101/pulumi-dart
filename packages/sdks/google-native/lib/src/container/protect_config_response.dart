// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workload_config_response.dart';

/// ProtectConfig defines the flags needed to enable/disable features for the Protect API.
class const ProtectConfigResponse({
  /// WorkloadConfig defines which actions are enabled for a cluster's workload configurations.
  required final pulumi.Input<WorkloadConfigResponse> workloadConfig,

  /// Sets which mode to use for Protect workload vulnerability scanning feature.
  required final pulumi.Input<String> workloadVulnerabilityMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'workloadConfig':
          pulumi.Input.mapInputValue<
            WorkloadConfigResponse,
            Map<String, dynamic>
          >(workloadConfig, (value) => value.toMap()),
      'workloadVulnerabilityMode': workloadVulnerabilityMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      workloadConfig: pulumi.decodeObjectInput(
        map['workloadConfig'],
        WorkloadConfigResponse.fromMap,
      ),
      workloadVulnerabilityMode: pulumi.decodeInput(
        map['workloadVulnerabilityMode'],
        pulumi.decodeString,
      ),
    );
  }
}
