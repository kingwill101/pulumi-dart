// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'task_properties_response.dart';

/// Task properties of the software update configuration.
class const SoftwareUpdateConfigurationTasksResponse({
  /// Post task properties.
  final pulumi.Input<TaskPropertiesResponse?>? postTask,

  /// Pre task properties.
  final pulumi.Input<TaskPropertiesResponse?>? preTask,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'postTask':
          ?pulumi.Input.mapOptionalInputValue<
            TaskPropertiesResponse,
            Map<String, dynamic>
          >(postTask, (value) => value.toMap()),
      'preTask':
          ?pulumi.Input.mapOptionalInputValue<
            TaskPropertiesResponse,
            Map<String, dynamic>
          >(preTask, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      postTask: pulumi.decodeOptionalObjectInput(
        map['postTask'],
        TaskPropertiesResponse.fromMap,
      ),
      preTask: pulumi.decodeOptionalObjectInput(
        map['preTask'],
        TaskPropertiesResponse.fromMap,
      ),
    );
  }
}
