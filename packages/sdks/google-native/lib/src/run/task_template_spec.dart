// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'task_spec.dart';

/// TaskTemplateSpec describes the data a task should have when created from a template.
class const TaskTemplateSpec({
  /// Optional. Specification of the desired behavior of the task.
  final pulumi.Input<TaskSpec?>? spec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'spec':
          ?pulumi.Input.mapOptionalInputValue<TaskSpec, Map<String, dynamic>>(
            spec,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      spec: pulumi.decodeOptionalObjectInput(map['spec'], TaskSpec.fromMap),
    );
  }
}
