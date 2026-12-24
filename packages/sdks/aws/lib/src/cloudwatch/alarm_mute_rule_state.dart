// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alarm_mute_rule_mute_targets.dart';
import 'alarm_mute_rule_rule.dart';

/// Input properties used for looking up and filtering AlarmMuteRule resources.
class const AlarmMuteRuleState({
  /// ARN of the Alarm Mute Rule.
  final pulumi.Input<String?>? arn,

  /// Description of the alarm mute rule.
  final pulumi.Input<String?>? description,

  /// Date and time in [RFC3339 format](https://tools.ietf.org/html/rfc3339#section-5.8) when the mute rule expires. Seconds must be set to `00` (e.g., `2026-12-31T23:59:00Z`). Must not be set when using `at()` expressions.
  final pulumi.Input<String?>? expireDate,

  /// Timestamp of when the mute rule was last updated.
  final pulumi.Input<String?>? lastUpdatedTimestamp,

  /// Alarms to mute. See `muteTargets` block below for details.
  final pulumi.Input<AlarmMuteRuleMuteTargets?>? muteTargets,

  /// Indicates whether the mute rule is one-time or recurring. Valid values are `ONE_TIME` or `RECURRING`. See [Alarm mute rules](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/alarm-mute-rules.html) for details.
  final pulumi.Input<String?>? muteType,

  /// Name of the alarm mute rule. Changing this forces a new resource.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Rule definition for the mute rule. See `rule` block below for details.
  ///
  /// The following arguments are optional:
  final pulumi.Input<AlarmMuteRuleRule?>? rule,

  /// Date and time in [RFC3339 format](https://tools.ietf.org/html/rfc3339#section-5.8) when the mute rule becomes active. Seconds must be set to `00` (e.g., `2026-01-01T00:00:00Z`). Must not be set when using `at()` expressions.
  final pulumi.Input<String?>? startDate,

  /// Current status of the mute rule. Valid values are `SCHEDULED`, `ACTIVE`, or `EXPIRED`.
  final pulumi.Input<String?>? status,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'expireDate': ?expireDate,
      'lastUpdatedTimestamp': ?lastUpdatedTimestamp,
      'muteTargets':
          ?pulumi.Input.mapOptionalInputValue<
            AlarmMuteRuleMuteTargets,
            Map<String, dynamic>
          >(muteTargets, (value) => value.toMap()),
      'muteType': ?muteType,
      'name': ?name,
      'region': ?region,
      'rule':
          ?pulumi.Input.mapOptionalInputValue<
            AlarmMuteRuleRule,
            Map<String, dynamic>
          >(rule, (value) => value.toMap()),
      'startDate': ?startDate,
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      expireDate: pulumi.decodeOptionalInput(
        map['expireDate'],
        pulumi.decodeString,
      ),
      lastUpdatedTimestamp: pulumi.decodeOptionalInput(
        map['lastUpdatedTimestamp'],
        pulumi.decodeString,
      ),
      muteTargets: pulumi.decodeOptionalObjectInput(
        map['muteTargets'],
        AlarmMuteRuleMuteTargets.fromMap,
      ),
      muteType: pulumi.decodeOptionalInput(
        map['muteType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      rule: pulumi.decodeOptionalObjectInput(
        map['rule'],
        AlarmMuteRuleRule.fromMap,
      ),
      startDate: pulumi.decodeOptionalInput(
        map['startDate'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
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
