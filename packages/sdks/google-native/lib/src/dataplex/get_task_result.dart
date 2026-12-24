// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_task_execution_spec_response.dart';
import 'google_cloud_dataplex_v1_task_execution_status_response.dart';
import 'google_cloud_dataplex_v1_task_notebook_task_config_response.dart';
import 'google_cloud_dataplex_v1_task_spark_task_config_response.dart';
import 'google_cloud_dataplex_v1_task_trigger_spec_response.dart';

/// Result data returned by getTask.
class const GetTaskResult({
  /// The time when the task was created.
  final String? createTime,

  /// Optional. Description of the task.
  final String? description,

  /// Optional. User friendly display name.
  final String? displayName,

  /// Spec related to how a task is executed.
  final GoogleCloudDataplexV1TaskExecutionSpecResponse? executionSpec,

  /// Status of the latest task executions.
  final GoogleCloudDataplexV1TaskExecutionStatusResponse? executionStatus,

  /// Optional. User-defined labels for the task.
  final Map<String, String>? labels,

  /// The relative resource name of the task, of the form: projects/{project_number}/locations/{location_id}/lakes/{lake_id}/ tasks/{task_id}.
  final String? name,

  /// Config related to running scheduled Notebooks.
  final GoogleCloudDataplexV1TaskNotebookTaskConfigResponse? notebook,

  /// Config related to running custom Spark tasks.
  final GoogleCloudDataplexV1TaskSparkTaskConfigResponse? spark,

  /// Current state of the task.
  final String? state,

  /// Spec related to how often and when a task should be triggered.
  final GoogleCloudDataplexV1TaskTriggerSpecResponse? triggerSpec,

  /// System generated globally unique ID for the task. This ID will be different if the task is deleted and re-created with the same name.
  final String? uid,

  /// The time when the task was last updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'displayName': ?displayName,
      'executionSpec': ?executionSpec?.toMap(),
      'executionStatus': ?executionStatus?.toMap(),
      'labels': ?labels,
      'name': ?name,
      'notebook': ?notebook?.toMap(),
      'spark': ?spark?.toMap(),
      'state': ?state,
      'triggerSpec': ?triggerSpec?.toMap(),
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      executionSpec: pulumi.decodeNullableObject(
        map['executionSpec'],
        GoogleCloudDataplexV1TaskExecutionSpecResponse.fromMap,
      ),
      executionStatus: pulumi.decodeNullableObject(
        map['executionStatus'],
        GoogleCloudDataplexV1TaskExecutionStatusResponse.fromMap,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      notebook: pulumi.decodeNullableObject(
        map['notebook'],
        GoogleCloudDataplexV1TaskNotebookTaskConfigResponse.fromMap,
      ),
      spark: pulumi.decodeNullableObject(
        map['spark'],
        GoogleCloudDataplexV1TaskSparkTaskConfigResponse.fromMap,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      triggerSpec: pulumi.decodeNullableObject(
        map['triggerSpec'],
        GoogleCloudDataplexV1TaskTriggerSpecResponse.fromMap,
      ),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
