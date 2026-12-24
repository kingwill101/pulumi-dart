// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auto_heal_action_type.dart';
import 'auto_heal_custom_action.dart';

/// Actions which to take by the auto-heal module when a rule is triggered.
class const AutoHealActions({
  /// Predefined action to be taken.
  final pulumi.Input<AutoHealActionType?>? actionType,

  /// Custom action to be taken.
  final pulumi.Input<AutoHealCustomAction?>? customAction,

  /// Minimum time the process must execute
  /// before taking the action
  final pulumi.Input<String?>? minProcessExecutionTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionType':
          ?pulumi.Input.mapOptionalInputValue<AutoHealActionType, String>(
            actionType,
            (value) => value.wireValue,
          ),
      'customAction':
          ?pulumi.Input.mapOptionalInputValue<
            AutoHealCustomAction,
            Map<String, dynamic>
          >(customAction, (value) => value.toMap()),
      'minProcessExecutionTime': ?minProcessExecutionTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionType: pulumi.decodeEnumOptionalInput(
        map['actionType'],
        AutoHealActionType.fromValue,
      ),
      customAction: pulumi.decodeOptionalObjectInput(
        map['customAction'],
        AutoHealCustomAction.fromMap,
      ),
      minProcessExecutionTime: pulumi.decodeOptionalInput(
        map['minProcessExecutionTime'],
        pulumi.decodeString,
      ),
    );
  }
}
