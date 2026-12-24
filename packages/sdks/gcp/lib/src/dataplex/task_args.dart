// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'task_execution_spec.dart';
import 'task_notebook.dart';
import 'task_spark.dart';
import 'task_trigger_spec.dart';

/// {@template pulumi_dataplex_task_task_args_doc}
/// The set of arguments for Task.
/// {@endtemplate}
/// {@macro pulumi_dataplex_task_task_args_doc}
class const TaskArgs({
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

  /// Configuration for the cluster
  /// Structure is documented below.
  required final pulumi.Input<TaskExecutionSpec> executionSpec,

  /// User-defined labels for the task.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The lake in which the task will be created in.
  final pulumi.Input<String?>? lake,

  /// The location in which the task will be created in.
  final pulumi.Input<String?>? location,

  /// A service with manual scaling runs continuously, allowing you to perform complex initialization and rely on the state of its memory over time.
  /// Structure is documented below.
  final pulumi.Input<TaskNotebook?>? notebook,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// A service with manual scaling runs continuously, allowing you to perform complex initialization and rely on the state of its memory over time.
  /// Structure is documented below.
  final pulumi.Input<TaskSpark?>? spark,

  /// The task Id of the task.
  final pulumi.Input<String?>? taskId,

  /// Configuration for the cluster
  /// Structure is documented below.
  required final pulumi.Input<TaskTriggerSpec> triggerSpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': ?displayName,
      'executionSpec':
          pulumi.Input.mapInputValue<TaskExecutionSpec, Map<String, dynamic>>(
            executionSpec,
            (value) => value.toMap(),
          ),
      'labels': ?labels,
      'lake': ?lake,
      'location': ?location,
      'notebook':
          ?pulumi.Input.mapOptionalInputValue<
            TaskNotebook,
            Map<String, dynamic>
          >(notebook, (value) => value.toMap()),
      'project': ?project,
      'spark':
          ?pulumi.Input.mapOptionalInputValue<TaskSpark, Map<String, dynamic>>(
            spark,
            (value) => value.toMap(),
          ),
      'taskId': ?taskId,
      'triggerSpec':
          pulumi.Input.mapInputValue<TaskTriggerSpec, Map<String, dynamic>>(
            triggerSpec,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
      executionSpec: pulumi.decodeObjectInput(
        map['executionSpec'],
        TaskExecutionSpec.fromMap,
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
      notebook: pulumi.decodeOptionalObjectInput(
        map['notebook'],
        TaskNotebook.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      spark: pulumi.decodeOptionalObjectInput(map['spark'], TaskSpark.fromMap),
      taskId: pulumi.decodeOptionalInput(map['taskId'], pulumi.decodeString),
      triggerSpec: pulumi.decodeObjectInput(
        map['triggerSpec'],
        TaskTriggerSpec.fromMap,
      ),
    );
  }
}
