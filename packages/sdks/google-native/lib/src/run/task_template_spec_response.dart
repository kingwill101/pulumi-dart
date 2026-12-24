// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'task_spec_response.dart';

/// TaskTemplateSpec describes the data a task should have when created from a template.
class const TaskTemplateSpecResponse({
  /// Optional. Specification of the desired behavior of the task.
  required final pulumi.Input<TaskSpecResponse> spec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'spec':
          pulumi.Input.mapInputValue<TaskSpecResponse, Map<String, dynamic>>(
            spec,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      spec: pulumi.decodeObjectInput(map['spec'], TaskSpecResponse.fromMap),
    );
  }
}
