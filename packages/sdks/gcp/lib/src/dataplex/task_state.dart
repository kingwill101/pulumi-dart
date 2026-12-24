// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'task_execution_spec.dart';
import 'task_execution_status.dart';
import 'task_notebook.dart';
import 'task_spark.dart';
import 'task_trigger_spec.dart';

/// Input properties used for looking up and filtering Task resources.
class const TaskState({
  /// The time when the task was created.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// User-provided description of the task.
  final pulumi.Input<String?>? description,

  /// User friendly display name.
  final pulumi.Input<String?>? displayName,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// Configuration for the cluster
  /// Structure is documented below.
  final pulumi.Input<TaskExecutionSpec?>? executionSpec,

  /// Configuration for the cluster
  /// Structure is documented below.
  final pulumi.Input<List<TaskExecutionStatus>?>? executionStatuses,

  /// User-defined labels for the task.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The lake in which the task will be created in.
  final pulumi.Input<String?>? lake,

  /// The location in which the task will be created in.
  final pulumi.Input<String?>? location,

  /// (Output)
  /// The relative resource name of the job, of the form: projects/{project_number}/locations/{locationId}/lakes/{lakeId}/tasks/{taskId}/jobs/{jobId}.
  final pulumi.Input<String?>? name,

  /// A service with manual scaling runs continuously, allowing you to perform complex initialization and rely on the state of its memory over time.
  /// Structure is documented below.
  final pulumi.Input<TaskNotebook?>? notebook,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// A service with manual scaling runs continuously, allowing you to perform complex initialization and rely on the state of its memory over time.
  /// Structure is documented below.
  final pulumi.Input<TaskSpark?>? spark,

  /// (Output)
  /// Execution state for the job.
  final pulumi.Input<String?>? state,

  /// The task Id of the task.
  final pulumi.Input<String?>? taskId,

  /// Configuration for the cluster
  /// Structure is documented below.
  final pulumi.Input<TaskTriggerSpec?>? triggerSpec,

  /// (Output)
  /// System generated globally unique ID for the job.
  final pulumi.Input<String?>? uid,

  /// (Output)
  /// Last update time of the status.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': ?displayName,
      'effectiveLabels': ?effectiveLabels,
      'executionSpec':
          ?pulumi.Input.mapOptionalInputValue<
            TaskExecutionSpec,
            Map<String, dynamic>
          >(executionSpec, (value) => value.toMap()),
      'executionStatuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<TaskExecutionStatus>,
            List<Map<String, dynamic>>
          >(
            executionStatuses,
            (value) =>
                pulumi.Input.encodeList<
                  TaskExecutionStatus,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'labels': ?labels,
      'lake': ?lake,
      'location': ?location,
      'name': ?name,
      'notebook':
          ?pulumi.Input.mapOptionalInputValue<
            TaskNotebook,
            Map<String, dynamic>
          >(notebook, (value) => value.toMap()),
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'spark':
          ?pulumi.Input.mapOptionalInputValue<TaskSpark, Map<String, dynamic>>(
            spark,
            (value) => value.toMap(),
          ),
      'state': ?state,
      'taskId': ?taskId,
      'triggerSpec':
          ?pulumi.Input.mapOptionalInputValue<
            TaskTriggerSpec,
            Map<String, dynamic>
          >(triggerSpec, (value) => value.toMap()),
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      executionSpec: pulumi.decodeOptionalObjectInput(
        map['executionSpec'],
        TaskExecutionSpec.fromMap,
      ),
      executionStatuses: pulumi.decodeOptionalInput(
        map['executionStatuses'],
        (value) => pulumi.decodeObjectList(value, TaskExecutionStatus.fromMap),
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      lake: pulumi.decodeOptionalInput(map['lake'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      notebook: pulumi.decodeOptionalObjectInput(
        map['notebook'],
        TaskNotebook.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      spark: pulumi.decodeOptionalObjectInput(map['spark'], TaskSpark.fromMap),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      taskId: pulumi.decodeOptionalInput(map['taskId'], pulumi.decodeString),
      triggerSpec: pulumi.decodeOptionalObjectInput(
        map['triggerSpec'],
        TaskTriggerSpec.fromMap,
      ),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
