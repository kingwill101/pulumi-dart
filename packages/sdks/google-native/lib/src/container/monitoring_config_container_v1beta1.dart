// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'advanced_datapath_observability_config_container_v1beta1.dart';
import 'managed_prometheus_config_container_v1beta1.dart';
import 'monitoring_component_config_container_v1beta1.dart';

/// MonitoringConfig is cluster monitoring configuration.
class const MonitoringConfigContainerV1beta1({
  /// Configuration of Advanced Datapath Observability features.
  final pulumi.Input<AdvancedDatapathObservabilityConfigContainerV1beta1?>?
  advancedDatapathObservabilityConfig,

  /// Monitoring components configuration
  final pulumi.Input<MonitoringComponentConfigContainerV1beta1?>?
  componentConfig,

  /// Enable Google Cloud Managed Service for Prometheus in the cluster.
  final pulumi.Input<ManagedPrometheusConfigContainerV1beta1?>?
  managedPrometheusConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedDatapathObservabilityConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AdvancedDatapathObservabilityConfigContainerV1beta1,
            Map<String, dynamic>
          >(advancedDatapathObservabilityConfig, (value) => value.toMap()),
      'componentConfig':
          ?pulumi.Input.mapOptionalInputValue<
            MonitoringComponentConfigContainerV1beta1,
            Map<String, dynamic>
          >(componentConfig, (value) => value.toMap()),
      'managedPrometheusConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedPrometheusConfigContainerV1beta1,
            Map<String, dynamic>
          >(managedPrometheusConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedDatapathObservabilityConfig: pulumi.decodeOptionalObjectInput(
        map['advancedDatapathObservabilityConfig'],
        AdvancedDatapathObservabilityConfigContainerV1beta1.fromMap,
      ),
      componentConfig: pulumi.decodeOptionalObjectInput(
        map['componentConfig'],
        MonitoringComponentConfigContainerV1beta1.fromMap,
      ),
      managedPrometheusConfig: pulumi.decodeOptionalObjectInput(
        map['managedPrometheusConfig'],
        ManagedPrometheusConfigContainerV1beta1.fromMap,
      ),
    );
  }
}
