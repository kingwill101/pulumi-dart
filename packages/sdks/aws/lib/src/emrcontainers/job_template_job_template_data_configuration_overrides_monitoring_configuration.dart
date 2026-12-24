// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_template_job_template_data_configuration_overrides_monitoring_configuration_cloud_watch_monitoring_configuration.dart';
import 'job_template_job_template_data_configuration_overrides_monitoring_configuration_s3_monitoring_configuration.dart';

class const JobTemplateJobTemplateDataConfigurationOverridesMonitoringConfiguration({
  /// Monitoring configurations for CloudWatch.
  final pulumi.Input<
    JobTemplateJobTemplateDataConfigurationOverridesMonitoringConfigurationCloudWatchMonitoringConfiguration?
  >?
  cloudWatchMonitoringConfiguration,

  /// Monitoring configurations for the persistent application UI.
  final pulumi.Input<String?>? persistentAppUi,

  /// Amazon S3 configuration for monitoring log publishing.
  final pulumi.Input<
    JobTemplateJobTemplateDataConfigurationOverridesMonitoringConfigurationS3MonitoringConfiguration?
  >?
  s3MonitoringConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudWatchMonitoringConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            JobTemplateJobTemplateDataConfigurationOverridesMonitoringConfigurationCloudWatchMonitoringConfiguration,
            Map<String, dynamic>
          >(cloudWatchMonitoringConfiguration, (value) => value.toMap()),
      'persistentAppUi': ?persistentAppUi,
      's3MonitoringConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            JobTemplateJobTemplateDataConfigurationOverridesMonitoringConfigurationS3MonitoringConfiguration,
            Map<String, dynamic>
          >(s3MonitoringConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudWatchMonitoringConfiguration: pulumi.decodeOptionalObjectInput(
        map['cloudWatchMonitoringConfiguration'],
        JobTemplateJobTemplateDataConfigurationOverridesMonitoringConfigurationCloudWatchMonitoringConfiguration
            .fromMap,
      ),
      persistentAppUi: pulumi.decodeOptionalInput(
        map['persistentAppUi'],
        pulumi.decodeString,
      ),
      s3MonitoringConfiguration: pulumi.decodeOptionalObjectInput(
        map['s3MonitoringConfiguration'],
        JobTemplateJobTemplateDataConfigurationOverridesMonitoringConfigurationS3MonitoringConfiguration
            .fromMap,
      ),
    );
  }
}
