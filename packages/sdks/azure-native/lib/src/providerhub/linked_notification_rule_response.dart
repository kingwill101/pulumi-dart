// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LinkedNotificationRuleResponse({
  /// The actions.
  final pulumi.Input<List<String>?>? actions,

  /// The actions on failed operation.
  final pulumi.Input<List<String>?>? actionsOnFailedOperation,

  /// The fast path actions.
  final pulumi.Input<List<String>?>? fastPathActions,

  /// The fast path action on failed operation.
  final pulumi.Input<List<String>?>? fastPathActionsOnFailedOperation,

  /// This is a TimeSpan property.
  final pulumi.Input<String?>? linkedNotificationTimeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions': ?actions,
      'actionsOnFailedOperation': ?actionsOnFailedOperation,
      'fastPathActions': ?fastPathActions,
      'fastPathActionsOnFailedOperation': ?fastPathActionsOnFailedOperation,
      'linkedNotificationTimeout': ?linkedNotificationTimeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptionalInput(
        map['actions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      actionsOnFailedOperation: pulumi.decodeOptionalInput(
        map['actionsOnFailedOperation'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      fastPathActions: pulumi.decodeOptionalInput(
        map['fastPathActions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      fastPathActionsOnFailedOperation: pulumi.decodeOptionalInput(
        map['fastPathActionsOnFailedOperation'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      linkedNotificationTimeout: pulumi.decodeOptionalInput(
        map['linkedNotificationTimeout'],
        pulumi.decodeString,
      ),
    );
  }
}
