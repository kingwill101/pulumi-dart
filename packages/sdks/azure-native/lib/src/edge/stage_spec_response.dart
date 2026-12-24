// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'task_option_response.dart';
import 'task_spec_response.dart';

/// Stage Properties
class const StageSpecResponse({
  /// Name of Stage
  required final pulumi.Input<String> name,

  /// Stage specification
  final pulumi.Input<dynamic>? specification,

  /// Task option for the stage
  final pulumi.Input<TaskOptionResponse?>? taskOption,

  /// List of tasks in the stage
  final pulumi.Input<List<TaskSpecResponse>?>? tasks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'specification': ?specification,
      'taskOption':
          ?pulumi.Input.mapOptionalInputValue<
            TaskOptionResponse,
            Map<String, dynamic>
          >(taskOption, (value) => value.toMap()),
      'tasks':
          ?pulumi.Input.mapOptionalInputValue<
            List<TaskSpecResponse>,
            List<Map<String, dynamic>>
          >(
            tasks,
            (value) =>
                pulumi.Input.encodeList<TaskSpecResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      specification: pulumi.decodeOptionalInput(
        map['specification'],
        (value) => value,
      ),
      taskOption: pulumi.decodeOptionalObjectInput(
        map['taskOption'],
        TaskOptionResponse.fromMap,
      ),
      tasks: pulumi.decodeOptionalInput(
        map['tasks'],
        (value) => pulumi.decodeObjectList(value, TaskSpecResponse.fromMap),
      ),
    );
  }
}
