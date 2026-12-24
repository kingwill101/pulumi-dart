// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_monitoring_configuration_cloudwatch_logging_configuration.dart';
import 'application_monitoring_configuration_managed_persistence_monitoring_configuration.dart';
import 'application_monitoring_configuration_prometheus_monitoring_configuration.dart';
import 'application_monitoring_configuration_s3_monitoring_configuration.dart';

class const ApplicationMonitoringConfiguration({
  /// The Amazon CloudWatch configuration for monitoring logs.
  final pulumi.Input<
    ApplicationMonitoringConfigurationCloudwatchLoggingConfiguration?
  >?
  cloudwatchLoggingConfiguration,

  /// The managed log persistence configuration for monitoring logs.
  final pulumi.Input<
    ApplicationMonitoringConfigurationManagedPersistenceMonitoringConfiguration?
  >?
  managedPersistenceMonitoringConfiguration,

  /// The Prometheus configuration for monitoring metrics.
  final pulumi.Input<
    ApplicationMonitoringConfigurationPrometheusMonitoringConfiguration?
  >?
  prometheusMonitoringConfiguration,

  /// The Amazon S3 configuration for monitoring log publishing.
  final pulumi.Input<
    ApplicationMonitoringConfigurationS3MonitoringConfiguration?
  >?
  s3MonitoringConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudwatchLoggingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationMonitoringConfigurationCloudwatchLoggingConfiguration,
            Map<String, dynamic>
          >(cloudwatchLoggingConfiguration, (value) => value.toMap()),
      'managedPersistenceMonitoringConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationMonitoringConfigurationManagedPersistenceMonitoringConfiguration,
            Map<String, dynamic>
          >(
            managedPersistenceMonitoringConfiguration,
            (value) => value.toMap(),
          ),
      'prometheusMonitoringConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationMonitoringConfigurationPrometheusMonitoringConfiguration,
            Map<String, dynamic>
          >(prometheusMonitoringConfiguration, (value) => value.toMap()),
      's3MonitoringConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationMonitoringConfigurationS3MonitoringConfiguration,
            Map<String, dynamic>
          >(s3MonitoringConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudwatchLoggingConfiguration: pulumi.decodeOptionalObjectInput(
        map['cloudwatchLoggingConfiguration'],
        ApplicationMonitoringConfigurationCloudwatchLoggingConfiguration
            .fromMap,
      ),
      managedPersistenceMonitoringConfiguration: pulumi.decodeOptionalObjectInput(
        map['managedPersistenceMonitoringConfiguration'],
        ApplicationMonitoringConfigurationManagedPersistenceMonitoringConfiguration
            .fromMap,
      ),
      prometheusMonitoringConfiguration: pulumi.decodeOptionalObjectInput(
        map['prometheusMonitoringConfiguration'],
        ApplicationMonitoringConfigurationPrometheusMonitoringConfiguration
            .fromMap,
      ),
      s3MonitoringConfiguration: pulumi.decodeOptionalObjectInput(
        map['s3MonitoringConfiguration'],
        ApplicationMonitoringConfigurationS3MonitoringConfiguration.fromMap,
      ),
    );
  }
}
