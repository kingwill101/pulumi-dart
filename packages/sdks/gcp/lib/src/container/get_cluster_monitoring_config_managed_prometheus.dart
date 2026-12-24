// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_monitoring_config_managed_prometheus_auto_monitoring_config.dart';

class const GetClusterMonitoringConfigManagedPrometheus({
  /// Configuration for GKE Workload Auto-Monitoring.
  required final pulumi.Input<
    List<GetClusterMonitoringConfigManagedPrometheusAutoMonitoringConfig>
  >
  autoMonitoringConfigs,

  /// Whether or not the managed collection is enabled.
  required final pulumi.Input<bool> enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoMonitoringConfigs':
          pulumi.Input.mapInputValue<
            List<
              GetClusterMonitoringConfigManagedPrometheusAutoMonitoringConfig
            >,
            List<Map<String, dynamic>>
          >(
            autoMonitoringConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterMonitoringConfigManagedPrometheusAutoMonitoringConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enabled': enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoMonitoringConfigs: pulumi.decodeInput(
        map['autoMonitoringConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterMonitoringConfigManagedPrometheusAutoMonitoringConfig
              .fromMap,
        ),
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
    );
  }
}
