// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines a manual action for the recovery orchestration group.
class const RecoveryGroupManualActionResponse({
  /// A description of the recovery orchestration group action, containing the instructions to be performed during this action.
  final pulumi.Input<String?>? description,

  /// The name of the recovery orchestration group action.
  required final pulumi.Input<String> name,

  /// The maximum amount of time, in minutes, allowed for the action to complete before it times out.
  required final pulumi.Input<int> timeoutInMinutes,

  /// Specifies the type of recovery orchestration group actions.
  /// Expected value is 'ManualAction'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': name,
      'timeoutInMinutes': timeoutInMinutes,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      timeoutInMinutes: pulumi.decodeInput(
        map['timeoutInMinutes'],
        pulumi.decodeInt,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
