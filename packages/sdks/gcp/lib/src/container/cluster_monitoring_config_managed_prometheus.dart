// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_monitoring_config_managed_prometheus_auto_monitoring_config.dart';

class const ClusterMonitoringConfigManagedPrometheus({
  /// Configuration options for GKE Auto-Monitoring.
  final pulumi.Input<
    ClusterMonitoringConfigManagedPrometheusAutoMonitoringConfig?
  >?
  autoMonitoringConfig,

  /// Whether or not the managed collection is enabled.
  required final pulumi.Input<bool> enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoMonitoringConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterMonitoringConfigManagedPrometheusAutoMonitoringConfig,
            Map<String, dynamic>
          >(autoMonitoringConfig, (value) => value.toMap()),
      'enabled': enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoMonitoringConfig: pulumi.decodeOptionalObjectInput(
        map['autoMonitoringConfig'],
        ClusterMonitoringConfigManagedPrometheusAutoMonitoringConfig.fromMap,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
    );
  }
}
