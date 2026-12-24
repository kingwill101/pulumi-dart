// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'attached_cluster_monitoring_config_managed_prometheus_config.dart';

class const AttachedClusterMonitoringConfig({
  /// Enable Google Cloud Managed Service for Prometheus in the cluster.
  /// Structure is documented below.
  final pulumi.Input<AttachedClusterMonitoringConfigManagedPrometheusConfig?>?
  managedPrometheusConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedPrometheusConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AttachedClusterMonitoringConfigManagedPrometheusConfig,
            Map<String, dynamic>
          >(managedPrometheusConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedPrometheusConfig: pulumi.decodeOptionalObjectInput(
        map['managedPrometheusConfig'],
        AttachedClusterMonitoringConfigManagedPrometheusConfig.fromMap,
      ),
    );
  }
}
