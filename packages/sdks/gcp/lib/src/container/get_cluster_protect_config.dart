// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_protect_config_workload_config.dart';

class const GetClusterProtectConfig({
  /// WorkloadConfig defines which actions are enabled for a cluster's workload configurations.
  required final pulumi.Input<List<GetClusterProtectConfigWorkloadConfig>>
  workloadConfigs,

  /// Sets which mode to use for Protect workload vulnerability scanning feature. Accepted values are DISABLED, BASIC.
  required final pulumi.Input<String> workloadVulnerabilityMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'workloadConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterProtectConfigWorkloadConfig>,
            List<Map<String, dynamic>>
          >(
            workloadConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterProtectConfigWorkloadConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'workloadVulnerabilityMode': workloadVulnerabilityMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      workloadConfigs: pulumi.decodeInput(
        map['workloadConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterProtectConfigWorkloadConfig.fromMap,
        ),
      ),
      workloadVulnerabilityMode: pulumi.decodeInput(
        map['workloadVulnerabilityMode'],
        pulumi.decodeString,
      ),
    );
  }
}
