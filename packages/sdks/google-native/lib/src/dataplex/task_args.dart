// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_task_execution_spec.dart';
import 'google_cloud_dataplex_v1_task_notebook_task_config.dart';
import 'google_cloud_dataplex_v1_task_spark_task_config.dart';
import 'google_cloud_dataplex_v1_task_trigger_spec.dart';

/// {@template pulumi_dataplex_v1_task_args_doc}
/// The set of arguments for Task.
/// {@endtemplate}
/// {@macro pulumi_dataplex_v1_task_args_doc}
class const TaskArgs({
  /// Optional. Description of the task.
  final pulumi.Input<String?>? description,

  /// Optional. User friendly display name.
  final pulumi.Input<String?>? displayName,

  /// Spec related to how a task is executed.
  required final pulumi.Input<GoogleCloudDataplexV1TaskExecutionSpec>
  executionSpec,

  /// Optional. User-defined labels for the task.
  final pulumi.Input<Map<String, String>?>? labels,
  required final pulumi.Input<String> lakeId,
  final pulumi.Input<String?>? location,

  /// Config related to running scheduled Notebooks.
  final pulumi.Input<GoogleCloudDataplexV1TaskNotebookTaskConfig?>? notebook,
  final pulumi.Input<String?>? project,

  /// Config related to running custom Spark tasks.
  final pulumi.Input<GoogleCloudDataplexV1TaskSparkTaskConfig?>? spark,

  /// Required. Task identifier.
  required final pulumi.Input<String> taskId,

  /// Spec related to how often and when a task should be triggered.
  required final pulumi.Input<GoogleCloudDataplexV1TaskTriggerSpec> triggerSpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'executionSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1TaskExecutionSpec,
            Map<String, dynamic>
          >(executionSpec, (value) => value.toMap()),
      'labels': ?labels,
      'lakeId': lakeId,
      'location': ?location,
      'notebook':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDataplexV1TaskNotebookTaskConfig,
            Map<String, dynamic>
          >(notebook, (value) => value.toMap()),
      'project': ?project,
      'spark':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDataplexV1TaskSparkTaskConfig,
            Map<String, dynamic>
          >(spark, (value) => value.toMap()),
      'taskId': taskId,
      'triggerSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1TaskTriggerSpec,
            Map<String, dynamic>
          >(triggerSpec, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      executionSpec: pulumi.decodeObjectInput(
        map['executionSpec'],
        GoogleCloudDataplexV1TaskExecutionSpec.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      lakeId: pulumi.decodeInput(map['lakeId'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      notebook: pulumi.decodeOptionalObjectInput(
        map['notebook'],
        GoogleCloudDataplexV1TaskNotebookTaskConfig.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      spark: pulumi.decodeOptionalObjectInput(
        map['spark'],
        GoogleCloudDataplexV1TaskSparkTaskConfig.fromMap,
      ),
      taskId: pulumi.decodeInput(map['taskId'], pulumi.decodeString),
      triggerSpec: pulumi.decodeObjectInput(
        map['triggerSpec'],
        GoogleCloudDataplexV1TaskTriggerSpec.fromMap,
      ),
    );
  }
}
