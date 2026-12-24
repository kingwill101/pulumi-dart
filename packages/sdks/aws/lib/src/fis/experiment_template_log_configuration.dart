// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'experiment_template_log_configuration_cloudwatch_logs_configuration.dart';
import 'experiment_template_log_configuration_s3_configuration.dart';

class const ExperimentTemplateLogConfiguration({
  /// Configuration for experiment logging to Amazon CloudWatch Logs. See below.
  final pulumi.Input<
    ExperimentTemplateLogConfigurationCloudwatchLogsConfiguration?
  >?
  cloudwatchLogsConfiguration,

  /// Schema version. See [documentation](https://docs.aws.amazon.com/fis/latest/userguide/monitoring-logging.html#experiment-log-schema) for the list of schema versions.
  required final pulumi.Input<int> logSchemaVersion,

  /// Configuration for experiment logging to Amazon S3. See below.
  final pulumi.Input<ExperimentTemplateLogConfigurationS3Configuration?>?
  s3Configuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudwatchLogsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ExperimentTemplateLogConfigurationCloudwatchLogsConfiguration,
            Map<String, dynamic>
          >(cloudwatchLogsConfiguration, (value) => value.toMap()),
      'logSchemaVersion': logSchemaVersion,
      's3Configuration':
          ?pulumi.Input.mapOptionalInputValue<
            ExperimentTemplateLogConfigurationS3Configuration,
            Map<String, dynamic>
          >(s3Configuration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudwatchLogsConfiguration: pulumi.decodeOptionalObjectInput(
        map['cloudwatchLogsConfiguration'],
        ExperimentTemplateLogConfigurationCloudwatchLogsConfiguration.fromMap,
      ),
      logSchemaVersion: pulumi.decodeInput(
        map['logSchemaVersion'],
        pulumi.decodeInt,
      ),
      s3Configuration: pulumi.decodeOptionalObjectInput(
        map['s3Configuration'],
        ExperimentTemplateLogConfigurationS3Configuration.fromMap,
      ),
    );
  }
}
