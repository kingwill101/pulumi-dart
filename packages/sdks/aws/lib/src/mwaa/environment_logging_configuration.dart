// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_logging_configuration_dag_processing_logs.dart';
import 'environment_logging_configuration_scheduler_logs.dart';
import 'environment_logging_configuration_task_logs.dart';
import 'environment_logging_configuration_webserver_logs.dart';
import 'environment_logging_configuration_worker_logs.dart';

class const EnvironmentLoggingConfiguration({
  /// Log configuration options for processing DAGs. See Module logging configuration blocks for details. Disabled by default.
  final pulumi.Input<EnvironmentLoggingConfigurationDagProcessingLogs?>?
  dagProcessingLogs,

  /// Log configuration options for the schedulers. See Module logging configuration blocks for details. Disabled by default.
  final pulumi.Input<EnvironmentLoggingConfigurationSchedulerLogs?>?
  schedulerLogs,

  /// Log configuration options for DAG tasks. See Module logging configuration blocks for details. Enabled by default with `INFO` log level.
  final pulumi.Input<EnvironmentLoggingConfigurationTaskLogs?>? taskLogs,

  /// Log configuration options for the webservers. See Module logging configuration blocks for details. Disabled by default.
  final pulumi.Input<EnvironmentLoggingConfigurationWebserverLogs?>?
  webserverLogs,

  /// Log configuration options for the workers. See Module logging configuration blocks for details. Disabled by default.
  final pulumi.Input<EnvironmentLoggingConfigurationWorkerLogs?>? workerLogs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dagProcessingLogs':
          ?pulumi.Input.mapOptionalInputValue<
            EnvironmentLoggingConfigurationDagProcessingLogs,
            Map<String, dynamic>
          >(dagProcessingLogs, (value) => value.toMap()),
      'schedulerLogs':
          ?pulumi.Input.mapOptionalInputValue<
            EnvironmentLoggingConfigurationSchedulerLogs,
            Map<String, dynamic>
          >(schedulerLogs, (value) => value.toMap()),
      'taskLogs':
          ?pulumi.Input.mapOptionalInputValue<
            EnvironmentLoggingConfigurationTaskLogs,
            Map<String, dynamic>
          >(taskLogs, (value) => value.toMap()),
      'webserverLogs':
          ?pulumi.Input.mapOptionalInputValue<
            EnvironmentLoggingConfigurationWebserverLogs,
            Map<String, dynamic>
          >(webserverLogs, (value) => value.toMap()),
      'workerLogs':
          ?pulumi.Input.mapOptionalInputValue<
            EnvironmentLoggingConfigurationWorkerLogs,
            Map<String, dynamic>
          >(workerLogs, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dagProcessingLogs: pulumi.decodeOptionalObjectInput(
        map['dagProcessingLogs'],
        EnvironmentLoggingConfigurationDagProcessingLogs.fromMap,
      ),
      schedulerLogs: pulumi.decodeOptionalObjectInput(
        map['schedulerLogs'],
        EnvironmentLoggingConfigurationSchedulerLogs.fromMap,
      ),
      taskLogs: pulumi.decodeOptionalObjectInput(
        map['taskLogs'],
        EnvironmentLoggingConfigurationTaskLogs.fromMap,
      ),
      webserverLogs: pulumi.decodeOptionalObjectInput(
        map['webserverLogs'],
        EnvironmentLoggingConfigurationWebserverLogs.fromMap,
      ),
      workerLogs: pulumi.decodeOptionalObjectInput(
        map['workerLogs'],
        EnvironmentLoggingConfigurationWorkerLogs.fromMap,
      ),
    );
  }
}
