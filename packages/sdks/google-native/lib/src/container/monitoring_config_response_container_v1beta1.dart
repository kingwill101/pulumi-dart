// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'advanced_datapath_observability_config_response_container_v1beta1.dart';
import 'managed_prometheus_config_response_container_v1beta1.dart';
import 'monitoring_component_config_response_container_v1beta1.dart';

/// MonitoringConfig is cluster monitoring configuration.
class const MonitoringConfigResponseContainerV1beta1({
  /// Configuration of Advanced Datapath Observability features.
  required final pulumi.Input<
    AdvancedDatapathObservabilityConfigResponseContainerV1beta1
  >
  advancedDatapathObservabilityConfig,

  /// Monitoring components configuration
  required final pulumi.Input<MonitoringComponentConfigResponseContainerV1beta1>
  componentConfig,

  /// Enable Google Cloud Managed Service for Prometheus in the cluster.
  required final pulumi.Input<ManagedPrometheusConfigResponseContainerV1beta1>
  managedPrometheusConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedDatapathObservabilityConfig':
          pulumi.Input.mapInputValue<
            AdvancedDatapathObservabilityConfigResponseContainerV1beta1,
            Map<String, dynamic>
          >(advancedDatapathObservabilityConfig, (value) => value.toMap()),
      'componentConfig':
          pulumi.Input.mapInputValue<
            MonitoringComponentConfigResponseContainerV1beta1,
            Map<String, dynamic>
          >(componentConfig, (value) => value.toMap()),
      'managedPrometheusConfig':
          pulumi.Input.mapInputValue<
            ManagedPrometheusConfigResponseContainerV1beta1,
            Map<String, dynamic>
          >(managedPrometheusConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedDatapathObservabilityConfig: pulumi.decodeObjectInput(
        map['advancedDatapathObservabilityConfig'],
        AdvancedDatapathObservabilityConfigResponseContainerV1beta1.fromMap,
      ),
      componentConfig: pulumi.decodeObjectInput(
        map['componentConfig'],
        MonitoringComponentConfigResponseContainerV1beta1.fromMap,
      ),
      managedPrometheusConfig: pulumi.decodeObjectInput(
        map['managedPrometheusConfig'],
        ManagedPrometheusConfigResponseContainerV1beta1.fromMap,
      ),
    );
  }
}
