// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alarm_mute_rule_rule_schedule.dart';

class const AlarmMuteRuleRule({
  /// Schedule for the mute rule. See `schedule` block below for details.
  final pulumi.Input<AlarmMuteRuleRuleSchedule?>? schedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'schedule':
          ?pulumi.Input.mapOptionalInputValue<
            AlarmMuteRuleRuleSchedule,
            Map<String, dynamic>
          >(schedule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      schedule: pulumi.decodeOptionalObjectInput(
        map['schedule'],
        AlarmMuteRuleRuleSchedule.fromMap,
      ),
    );
  }
}
