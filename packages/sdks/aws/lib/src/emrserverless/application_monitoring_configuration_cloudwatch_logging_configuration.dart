// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_monitoring_configuration_cloudwatch_logging_configuration_log_type.dart';

class const ApplicationMonitoringConfigurationCloudwatchLoggingConfiguration({
  /// Enables CloudWatch logging.
  required final pulumi.Input<bool> enabled,

  /// KMS key ARN to encrypt the logs that you store in CloudWatch Logs.
  final pulumi.Input<String?>? encryptionKeyArn,

  /// The name of the log group in Amazon CloudWatch Logs where you want to publish your logs.
  final pulumi.Input<String?>? logGroupName,

  /// Prefix for the CloudWatch log stream name.
  final pulumi.Input<String?>? logStreamNamePrefix,

  /// The types of logs that you want to publish to CloudWatch. If you don't specify any log types, driver STDOUT and STDERR logs will be published to CloudWatch Logs by default. See logTypes for more details.
  final pulumi.Input<
    List<
      ApplicationMonitoringConfigurationCloudwatchLoggingConfigurationLogType
    >?
  >?
  logTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'encryptionKeyArn': ?encryptionKeyArn,
      'logGroupName': ?logGroupName,
      'logStreamNamePrefix': ?logStreamNamePrefix,
      'logTypes':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ApplicationMonitoringConfigurationCloudwatchLoggingConfigurationLogType
            >,
            List<Map<String, dynamic>>
          >(
            logTypes,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationMonitoringConfigurationCloudwatchLoggingConfigurationLogType,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      encryptionKeyArn: pulumi.decodeOptionalInput(
        map['encryptionKeyArn'],
        pulumi.decodeString,
      ),
      logGroupName: pulumi.decodeOptionalInput(
        map['logGroupName'],
        pulumi.decodeString,
      ),
      logStreamNamePrefix: pulumi.decodeOptionalInput(
        map['logStreamNamePrefix'],
        pulumi.decodeString,
      ),
      logTypes: pulumi.decodeOptionalInput(
        map['logTypes'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationMonitoringConfigurationCloudwatchLoggingConfigurationLogType
              .fromMap,
        ),
      ),
    );
  }
}
