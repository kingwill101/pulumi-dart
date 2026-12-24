// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auto_heal_custom_action_response.dart';

/// Actions which to take by the auto-heal module when a rule is triggered.
class const AutoHealActionsResponse({
  /// Predefined action to be taken.
  final pulumi.Input<String?>? actionType,

  /// Custom action to be taken.
  final pulumi.Input<AutoHealCustomActionResponse?>? customAction,

  /// Minimum time the process must execute
  /// before taking the action
  final pulumi.Input<String?>? minProcessExecutionTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionType': ?actionType,
      'customAction':
          ?pulumi.Input.mapOptionalInputValue<
            AutoHealCustomActionResponse,
            Map<String, dynamic>
          >(customAction, (value) => value.toMap()),
      'minProcessExecutionTime': ?minProcessExecutionTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionType: pulumi.decodeOptionalInput(
        map['actionType'],
        pulumi.decodeString,
      ),
      customAction: pulumi.decodeOptionalObjectInput(
        map['customAction'],
        AutoHealCustomActionResponse.fromMap,
      ),
      minProcessExecutionTime: pulumi.decodeOptionalInput(
        map['minProcessExecutionTime'],
        pulumi.decodeString,
      ),
    );
  }
}
