// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_definition_build_task_response.dart';

/// A task group executed during the image definition build.
class const ImageDefinitionBuildTaskGroupResponse({
  /// End time of the task group.
  required final pulumi.Input<String> endTime,

  /// The name of the task group.
  required final pulumi.Input<String> name,

  /// Start time of the task group.
  required final pulumi.Input<String> startTime,

  /// The status of the task group.
  required final pulumi.Input<String> status,

  /// The list of tasks executed during the task group.
  required final pulumi.Input<List<ImageDefinitionBuildTaskResponse>> tasks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTime': endTime,
      'name': name,
      'startTime': startTime,
      'status': status,
      'tasks':
          pulumi.Input.mapInputValue<
            List<ImageDefinitionBuildTaskResponse>,
            List<Map<String, dynamic>>
          >(
            tasks,
            (value) =>
                pulumi.Input.encodeList<
                  ImageDefinitionBuildTaskResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTime: pulumi.decodeInput(map['endTime'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      tasks: pulumi.decodeInput(
        map['tasks'],
        (value) => pulumi.decodeObjectList(
          value,
          ImageDefinitionBuildTaskResponse.fromMap,
        ),
      ),
    );
  }
}
