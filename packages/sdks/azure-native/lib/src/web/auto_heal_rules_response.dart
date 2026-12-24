// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auto_heal_actions_response.dart';
import 'auto_heal_triggers_response.dart';

/// Rules that can be defined for auto-heal.
class const AutoHealRulesResponse({
  /// Actions to be executed when a rule is triggered.
  final pulumi.Input<AutoHealActionsResponse?>? actions,

  /// Conditions that describe when to execute the auto-heal actions.
  final pulumi.Input<AutoHealTriggersResponse?>? triggers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          ?pulumi.Input.mapOptionalInputValue<
            AutoHealActionsResponse,
            Map<String, dynamic>
          >(actions, (value) => value.toMap()),
      'triggers':
          ?pulumi.Input.mapOptionalInputValue<
            AutoHealTriggersResponse,
            Map<String, dynamic>
          >(triggers, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptionalObjectInput(
        map['actions'],
        AutoHealActionsResponse.fromMap,
      ),
      triggers: pulumi.decodeOptionalObjectInput(
        map['triggers'],
        AutoHealTriggersResponse.fromMap,
      ),
    );
  }
}
