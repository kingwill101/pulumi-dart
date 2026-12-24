// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'task_properties.dart';

/// Task properties of the software update configuration.
class const SoftwareUpdateConfigurationTasks({
  /// Post task properties.
  final pulumi.Input<TaskProperties?>? postTask,

  /// Pre task properties.
  final pulumi.Input<TaskProperties?>? preTask,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'postTask':
          ?pulumi.Input.mapOptionalInputValue<
            TaskProperties,
            Map<String, dynamic>
          >(postTask, (value) => value.toMap()),
      'preTask':
          ?pulumi.Input.mapOptionalInputValue<
            TaskProperties,
            Map<String, dynamic>
          >(preTask, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      postTask: pulumi.decodeOptionalObjectInput(
        map['postTask'],
        TaskProperties.fromMap,
      ),
      preTask: pulumi.decodeOptionalObjectInput(
        map['preTask'],
        TaskProperties.fromMap,
      ),
    );
  }
}
