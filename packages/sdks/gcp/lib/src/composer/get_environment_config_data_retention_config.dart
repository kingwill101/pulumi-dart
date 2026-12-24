// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_environment_config_data_retention_config_airflow_metadata_retention_config.dart';
import 'get_environment_config_data_retention_config_task_logs_retention_config.dart';

class const GetEnvironmentConfigDataRetentionConfig({
  /// Optional. The policy for airflow metadata database retention.
  required final pulumi.Input<
    List<GetEnvironmentConfigDataRetentionConfigAirflowMetadataRetentionConfig>
  >
  airflowMetadataRetentionConfigs,

  /// Optional. The configuration setting for Task Logs.
  required final pulumi.Input<
    List<GetEnvironmentConfigDataRetentionConfigTaskLogsRetentionConfig>
  >
  taskLogsRetentionConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'airflowMetadataRetentionConfigs':
          pulumi.Input.mapInputValue<
            List<
              GetEnvironmentConfigDataRetentionConfigAirflowMetadataRetentionConfig
            >,
            List<Map<String, dynamic>>
          >(
            airflowMetadataRetentionConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetEnvironmentConfigDataRetentionConfigAirflowMetadataRetentionConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'taskLogsRetentionConfigs':
          pulumi.Input.mapInputValue<
            List<
              GetEnvironmentConfigDataRetentionConfigTaskLogsRetentionConfig
            >,
            List<Map<String, dynamic>>
          >(
            taskLogsRetentionConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetEnvironmentConfigDataRetentionConfigTaskLogsRetentionConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      airflowMetadataRetentionConfigs: pulumi.decodeInput(
        map['airflowMetadataRetentionConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEnvironmentConfigDataRetentionConfigAirflowMetadataRetentionConfig
              .fromMap,
        ),
      ),
      taskLogsRetentionConfigs: pulumi.decodeInput(
        map['taskLogsRetentionConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEnvironmentConfigDataRetentionConfigTaskLogsRetentionConfig
              .fromMap,
        ),
      ),
    );
  }
}
