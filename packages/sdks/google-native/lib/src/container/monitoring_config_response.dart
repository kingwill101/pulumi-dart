// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'advanced_datapath_observability_config_response.dart';
import 'managed_prometheus_config_response.dart';
import 'monitoring_component_config_response.dart';

/// MonitoringConfig is cluster monitoring configuration.
class const MonitoringConfigResponse({
  /// Configuration of Advanced Datapath Observability features.
  required final pulumi.Input<AdvancedDatapathObservabilityConfigResponse>
  advancedDatapathObservabilityConfig,

  /// Monitoring components configuration
  required final pulumi.Input<MonitoringComponentConfigResponse>
  componentConfig,

  /// Enable Google Cloud Managed Service for Prometheus in the cluster.
  required final pulumi.Input<ManagedPrometheusConfigResponse>
  managedPrometheusConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedDatapathObservabilityConfig':
          pulumi.Input.mapInputValue<
            AdvancedDatapathObservabilityConfigResponse,
            Map<String, dynamic>
          >(advancedDatapathObservabilityConfig, (value) => value.toMap()),
      'componentConfig':
          pulumi.Input.mapInputValue<
            MonitoringComponentConfigResponse,
            Map<String, dynamic>
          >(componentConfig, (value) => value.toMap()),
      'managedPrometheusConfig':
          pulumi.Input.mapInputValue<
            ManagedPrometheusConfigResponse,
            Map<String, dynamic>
          >(managedPrometheusConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedDatapathObservabilityConfig: pulumi.decodeObjectInput(
        map['advancedDatapathObservabilityConfig'],
        AdvancedDatapathObservabilityConfigResponse.fromMap,
      ),
      componentConfig: pulumi.decodeObjectInput(
        map['componentConfig'],
        MonitoringComponentConfigResponse.fromMap,
      ),
      managedPrometheusConfig: pulumi.decodeObjectInput(
        map['managedPrometheusConfig'],
        ManagedPrometheusConfigResponse.fromMap,
      ),
    );
  }
}
