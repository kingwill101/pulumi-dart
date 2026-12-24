// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The task that is next in line to be executed, if the condition specified evaluated to true.
class const GoogleCloudIntegrationsV1alphaNextTask({
  /// Standard filter expression for this task to become an eligible next task.
  final pulumi.Input<String?>? condition,

  /// User-provided description intended to give additional business context about the task.
  final pulumi.Input<String?>? description,

  /// User-provided label that is attached to this edge in the UI.
  final pulumi.Input<String?>? displayName,

  /// ID of the next task.
  final pulumi.Input<String?>? taskConfigId,

  /// Task number of the next task.
  final pulumi.Input<String?>? taskId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition': ?condition,
      'description': ?description,
      'displayName': ?displayName,
      'taskConfigId': ?taskConfigId,
      'taskId': ?taskId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeOptionalInput(
        map['condition'],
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
      taskConfigId: pulumi.decodeOptionalInput(
        map['taskConfigId'],
        pulumi.decodeString,
      ),
      taskId: pulumi.decodeOptionalInput(map['taskId'], pulumi.decodeString),
    );
  }
}
