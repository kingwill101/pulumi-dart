// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_config_data_retention_config_airflow_metadata_retention_config.dart';
import 'environment_config_data_retention_config_task_logs_retention_config.dart';

class const EnvironmentConfigDataRetentionConfig({
  /// Optional. The policy for airflow metadata database retention.
  final pulumi.Input<
    List<EnvironmentConfigDataRetentionConfigAirflowMetadataRetentionConfig>?
  >?
  airflowMetadataRetentionConfigs,

  /// Optional. The configuration setting for Task Logs.
  final pulumi.Input<
    List<EnvironmentConfigDataRetentionConfigTaskLogsRetentionConfig>?
  >?
  taskLogsRetentionConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'airflowMetadataRetentionConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              EnvironmentConfigDataRetentionConfigAirflowMetadataRetentionConfig
            >,
            List<Map<String, dynamic>>
          >(
            airflowMetadataRetentionConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  EnvironmentConfigDataRetentionConfigAirflowMetadataRetentionConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'taskLogsRetentionConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnvironmentConfigDataRetentionConfigTaskLogsRetentionConfig>,
            List<Map<String, dynamic>>
          >(
            taskLogsRetentionConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  EnvironmentConfigDataRetentionConfigTaskLogsRetentionConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      airflowMetadataRetentionConfigs: pulumi.decodeOptionalInput(
        map['airflowMetadataRetentionConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          EnvironmentConfigDataRetentionConfigAirflowMetadataRetentionConfig
              .fromMap,
        ),
      ),
      taskLogsRetentionConfigs: pulumi.decodeOptionalInput(
        map['taskLogsRetentionConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          EnvironmentConfigDataRetentionConfigTaskLogsRetentionConfig.fromMap,
        ),
      ),
    );
  }
}
