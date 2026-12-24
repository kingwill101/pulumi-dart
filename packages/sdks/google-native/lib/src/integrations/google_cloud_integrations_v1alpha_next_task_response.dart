// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The task that is next in line to be executed, if the condition specified evaluated to true.
class const GoogleCloudIntegrationsV1alphaNextTaskResponse({
  /// Standard filter expression for this task to become an eligible next task.
  required final pulumi.Input<String> condition,

  /// User-provided description intended to give additional business context about the task.
  required final pulumi.Input<String> description,

  /// User-provided label that is attached to this edge in the UI.
  required final pulumi.Input<String> displayName,

  /// ID of the next task.
  required final pulumi.Input<String> taskConfigId,

  /// Task number of the next task.
  required final pulumi.Input<String> taskId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition': condition,
      'description': description,
      'displayName': displayName,
      'taskConfigId': taskConfigId,
      'taskId': taskId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeInput(map['condition'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      taskConfigId: pulumi.decodeInput(
        map['taskConfigId'],
        pulumi.decodeString,
      ),
      taskId: pulumi.decodeInput(map['taskId'], pulumi.decodeString),
    );
  }
}
