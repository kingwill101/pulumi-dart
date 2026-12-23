// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'alert_notification_rule_target.dart';
import 'alert_notification_rule_trigger.dart';

class AlertNotificationRule {
  /// Destination for the notifications. See below.
  final pulumi.Input<AlertNotificationRuleTarget> target;
  /// Alert states that trigger the notifications. See below.
  final pulumi.Input<AlertNotificationRuleTrigger> trigger;

  /// Creates a new [AlertNotificationRule].
  /// [target] Destination for the notifications. See below.
  /// [trigger] Alert states that trigger the notifications. See below.
  const AlertNotificationRule({
    required this.target,
    required this.trigger,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'target': pulumi.Input.mapInputValue<AlertNotificationRuleTarget, Map<String, dynamic>>(target, (value) => value.toMap()),
      'trigger': pulumi.Input.mapInputValue<AlertNotificationRuleTrigger, Map<String, dynamic>>(trigger, (value) => value.toMap()),
    };
  }

  factory AlertNotificationRule.fromMap(Map<String, dynamic> map) {
    return AlertNotificationRule(
      target: pulumi.Input.fromValue(AlertNotificationRuleTarget.fromMap((map['target']! as Map).cast<String, dynamic>())),
      trigger: pulumi.Input.fromValue(AlertNotificationRuleTrigger.fromMap((map['trigger']! as Map).cast<String, dynamic>())),
    );
  }
}
