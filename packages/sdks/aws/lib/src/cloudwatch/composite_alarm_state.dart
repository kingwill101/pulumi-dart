// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'composite_alarm_actions_suppressor.dart';

/// Input properties used for looking up and filtering CompositeAlarm resources.
class const CompositeAlarmState({
  /// Indicates whether actions should be executed during any changes to the alarm state of the composite alarm. Defaults to `true`.
  final pulumi.Input<bool?>? actionsEnabled,

  /// Actions will be suppressed if the suppressor alarm is in the ALARM state.
  final pulumi.Input<CompositeAlarmActionsSuppressor?>? actionsSuppressor,

  /// The set of actions to execute when this alarm transitions to the `ALARM` state from any other state. Each action is specified as an ARN. Up to 5 actions are allowed.
  final pulumi.Input<List<String>?>? alarmActions,

  /// The description for the composite alarm.
  final pulumi.Input<String?>? alarmDescription,

  /// The name for the composite alarm. This name must be unique within the region.
  final pulumi.Input<String?>? alarmName,

  /// Expression that specifies which other alarms are to be evaluated to determine this composite alarm's state. For syntax, see [Creating a Composite Alarm](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/Create_Composite_Alarm.html). The maximum length is 10240 characters. Leading and trailing whitespace are not allowed.
  final pulumi.Input<String?>? alarmRule,

  /// The ARN of the composite alarm.
  final pulumi.Input<String?>? arn,

  /// The set of actions to execute when this alarm transitions to the `INSUFFICIENT_DATA` state from any other state. Each action is specified as an ARN. Up to 5 actions are allowed.
  final pulumi.Input<List<String>?>? insufficientDataActions,

  /// The set of actions to execute when this alarm transitions to an `OK` state from any other state. Each action is specified as an ARN. Up to 5 actions are allowed.
  final pulumi.Input<List<String>?>? okActions,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A map of tags to associate with the alarm. Up to 50 tags are allowed. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionsEnabled': ?actionsEnabled,
      'actionsSuppressor':
          ?pulumi.Input.mapOptionalInputValue<
            CompositeAlarmActionsSuppressor,
            Map<String, dynamic>
          >(actionsSuppressor, (value) => value.toMap()),
      'alarmActions': ?alarmActions,
      'alarmDescription': ?alarmDescription,
      'alarmName': ?alarmName,
      'alarmRule': ?alarmRule,
      'arn': ?arn,
      'insufficientDataActions': ?insufficientDataActions,
      'okActions': ?okActions,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionsEnabled: pulumi.decodeOptionalInput(
        map['actionsEnabled'],
        pulumi.decodeBool,
      ),
      actionsSuppressor: pulumi.decodeOptionalObjectInput(
        map['actionsSuppressor'],
        CompositeAlarmActionsSuppressor.fromMap,
      ),
      alarmActions: pulumi.decodeOptionalInput(
        map['alarmActions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      alarmDescription: pulumi.decodeOptionalInput(
        map['alarmDescription'],
        pulumi.decodeString,
      ),
      alarmName: pulumi.decodeOptionalInput(
        map['alarmName'],
        pulumi.decodeString,
      ),
      alarmRule: pulumi.decodeOptionalInput(
        map['alarmRule'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      insufficientDataActions: pulumi.decodeOptionalInput(
        map['insufficientDataActions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      okActions: pulumi.decodeOptionalInput(
        map['okActions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
