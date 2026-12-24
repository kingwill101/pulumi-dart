// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'advanced_datapath_observability_config.dart';
import 'managed_prometheus_config.dart';
import 'monitoring_component_config.dart';

/// MonitoringConfig is cluster monitoring configuration.
class const MonitoringConfig({
  /// Configuration of Advanced Datapath Observability features.
  final pulumi.Input<AdvancedDatapathObservabilityConfig?>?
  advancedDatapathObservabilityConfig,

  /// Monitoring components configuration
  final pulumi.Input<MonitoringComponentConfig?>? componentConfig,

  /// Enable Google Cloud Managed Service for Prometheus in the cluster.
  final pulumi.Input<ManagedPrometheusConfig?>? managedPrometheusConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedDatapathObservabilityConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AdvancedDatapathObservabilityConfig,
            Map<String, dynamic>
          >(advancedDatapathObservabilityConfig, (value) => value.toMap()),
      'componentConfig':
          ?pulumi.Input.mapOptionalInputValue<
            MonitoringComponentConfig,
            Map<String, dynamic>
          >(componentConfig, (value) => value.toMap()),
      'managedPrometheusConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedPrometheusConfig,
            Map<String, dynamic>
          >(managedPrometheusConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedDatapathObservabilityConfig: pulumi.decodeOptionalObjectInput(
        map['advancedDatapathObservabilityConfig'],
        AdvancedDatapathObservabilityConfig.fromMap,
      ),
      componentConfig: pulumi.decodeOptionalObjectInput(
        map['componentConfig'],
        MonitoringComponentConfig.fromMap,
      ),
      managedPrometheusConfig: pulumi.decodeOptionalObjectInput(
        map['managedPrometheusConfig'],
        ManagedPrometheusConfig.fromMap,
      ),
    );
  }
}
