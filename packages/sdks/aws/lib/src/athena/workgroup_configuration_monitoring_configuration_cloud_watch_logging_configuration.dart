// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workgroup_configuration_monitoring_configuration_cloud_watch_logging_configuration_log_type.dart';

class const WorkgroupConfigurationMonitoringConfigurationCloudWatchLoggingConfiguration({
  required final pulumi.Input<bool> enabled,

  /// Name of the log group in Amazon CloudWatch Logs where you want to publish your logs.
  final pulumi.Input<String?>? logGroup,

  /// Prefix for the CloudWatch log stream name.
  final pulumi.Input<String?>? logStreamNamePrefix,

  /// Repeatable block defining log types to be delivered to CloudWatch.
  final pulumi.Input<
    List<
      WorkgroupConfigurationMonitoringConfigurationCloudWatchLoggingConfigurationLogType
    >?
  >?
  logTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'logGroup': ?logGroup,
      'logStreamNamePrefix': ?logStreamNamePrefix,
      'logTypes':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              WorkgroupConfigurationMonitoringConfigurationCloudWatchLoggingConfigurationLogType
            >,
            List<Map<String, dynamic>>
          >(
            logTypes,
            (value) =>
                pulumi.Input.encodeList<
                  WorkgroupConfigurationMonitoringConfigurationCloudWatchLoggingConfigurationLogType,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      logGroup: pulumi.decodeOptionalInput(
        map['logGroup'],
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
          WorkgroupConfigurationMonitoringConfigurationCloudWatchLoggingConfigurationLogType
              .fromMap,
        ),
      ),
    );
  }
}
