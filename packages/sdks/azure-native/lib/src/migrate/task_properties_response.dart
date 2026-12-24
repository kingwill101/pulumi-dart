// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Task Properties class.
class const TaskPropertiesResponse({
  /// Task completion Date
  required final pulumi.Input<String> completionDate,

  /// Task Description
  final pulumi.Input<String?>? description,

  /// Task Dislay Name
  required final pulumi.Input<String> displayName,

  /// Indicates whether the task is editable.
  required final pulumi.Input<bool> isEditable,

  /// The status of the last operation.
  required final pulumi.Input<String> provisioningState,

  /// Task Scope
  required final pulumi.Input<String> scope,

  /// associated Wave Id
  required final pulumi.Input<String> scopeId,

  /// Task Stage
  final pulumi.Input<String?>? stage,

  /// Task Status
  required final pulumi.Input<String> status,

  /// Task Type
  required final pulumi.Input<String> taskType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'completionDate': completionDate,
      'description': ?description,
      'displayName': displayName,
      'isEditable': isEditable,
      'provisioningState': provisioningState,
      'scope': scope,
      'scopeId': scopeId,
      'stage': ?stage,
      'status': status,
      'taskType': taskType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      completionDate: pulumi.decodeInput(
        map['completionDate'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      isEditable: pulumi.decodeInput(map['isEditable'], pulumi.decodeBool),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
      scopeId: pulumi.decodeInput(map['scopeId'], pulumi.decodeString),
      stage: pulumi.decodeOptionalInput(map['stage'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      taskType: pulumi.decodeInput(map['taskType'], pulumi.decodeString),
    );
  }
}
