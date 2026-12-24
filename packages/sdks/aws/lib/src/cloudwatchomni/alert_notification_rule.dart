// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alert_notification_rule_target.dart';
import 'alert_notification_rule_trigger.dart';

class const AlertNotificationRule({
  /// Destination for the notifications. See below.
  required final pulumi.Input<AlertNotificationRuleTarget> target,

  /// Alert states that trigger the notifications. See below.
  required final pulumi.Input<AlertNotificationRuleTrigger> trigger,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'target':
          pulumi.Input.mapInputValue<
            AlertNotificationRuleTarget,
            Map<String, dynamic>
          >(target, (value) => value.toMap()),
      'trigger':
          pulumi.Input.mapInputValue<
            AlertNotificationRuleTrigger,
            Map<String, dynamic>
          >(trigger, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      target: pulumi.decodeObjectInput(
        map['target'],
        AlertNotificationRuleTarget.fromMap,
      ),
      trigger: pulumi.decodeObjectInput(
        map['trigger'],
        AlertNotificationRuleTrigger.fromMap,
      ),
    );
  }
}
