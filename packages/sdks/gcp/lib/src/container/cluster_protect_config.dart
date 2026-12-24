// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_protect_config_workload_config.dart';

class const ClusterProtectConfig({
  /// ) WorkloadConfig defines which actions are enabled for a cluster's workload configurations. Structure is documented below
  final pulumi.Input<ClusterProtectConfigWorkloadConfig?>? workloadConfig,

  /// ) Sets which mode to use for Protect workload vulnerability scanning feature. Accepted values are DISABLED, BASIC.
  final pulumi.Input<String?>? workloadVulnerabilityMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'workloadConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterProtectConfigWorkloadConfig,
            Map<String, dynamic>
          >(workloadConfig, (value) => value.toMap()),
      'workloadVulnerabilityMode': ?workloadVulnerabilityMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      workloadConfig: pulumi.decodeOptionalObjectInput(
        map['workloadConfig'],
        ClusterProtectConfigWorkloadConfig.fromMap,
      ),
      workloadVulnerabilityMode: pulumi.decodeOptionalInput(
        map['workloadVulnerabilityMode'],
        pulumi.decodeString,
      ),
    );
  }
}
