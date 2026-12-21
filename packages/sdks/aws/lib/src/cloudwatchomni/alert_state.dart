// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'alert_notification_rule.dart';
import 'alert_rule.dart';

/// Input properties used for looking up and filtering Alert resources.
class AlertState {
  /// Unique identifier of the alert.
  final pulumi.Input<String?>? alertId;
  /// ARN of the alert.
  final pulumi.Input<String?>? arn;
  /// Description of the alert. Removing the description replaces the alert, because the service does not support clearing it.
  final pulumi.Input<String?>? description;
  /// Name of the alert. Must be 1-256 characters. Names don't have to be unique within a space.
  final pulumi.Input<String?>? name;
  /// One or more rules that determine when and where notifications are sent. See below.
  final pulumi.Input<List<AlertNotificationRule>?>? notificationRules;
  /// Whether notifications are enabled for the alert. Defaults to `true`.
  final pulumi.Input<bool?>? notificationsEnabled;
  /// ID of the access profile the alert uses to evaluate its query and send notifications. The access profile must have an access grant that lets alerts assume it: principal type `ALERT` with the custom action `cloudwatch:AssumeAccessProfile` (see `aws.cloudwatchomni.AccessGrant`).
  final pulumi.Input<String?>? profileId;
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region;
  /// Rule that defines how the alert is evaluated. See below.
  final pulumi.Input<AlertRule?>? rule;
  /// ID of the space that contains the alert.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? spaceId;
  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags;
  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll;

  /// Creates a new [AlertState].
  /// [alertId] Unique identifier of the alert.
  /// [arn] ARN of the alert.
  /// [description] Description of the alert. Removing the description replaces the alert, because the service does not support clearing it.
  /// [name] Name of the alert. Must be 1-256 characters. Names don't have to be unique within a space.
  /// [notificationRules] One or more rules that determine when and where notifications are sent. See below.
  /// [notificationsEnabled] Whether notifications are enabled for the alert. Defaults to `true`.
  /// [profileId] ID of the access profile the alert uses to evaluate its query and send notifications. The access profile must have an access grant that lets alerts assume it: principal type `ALERT` with the custom action `cloudwatch:AssumeAccessProfile` (see `aws.cloudwatchomni.AccessGrant`).
  /// [region] Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  /// [rule] Rule that defines how the alert is evaluated. See below.
  /// [spaceId] ID of the space that contains the alert.
  /// [tags] Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  /// [tagsAll] Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  const AlertState({
    this.alertId,
    this.arn,
    this.description,
    this.name,
    this.notificationRules,
    this.notificationsEnabled,
    this.profileId,
    this.region,
    this.rule,
    this.spaceId,
    this.tags,
    this.tagsAll,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertId': ?alertId,
      'arn': ?arn,
      'description': ?description,
      'name': ?name,
      'notificationRules': ?pulumi.Input.mapOptionalInputValue<List<AlertNotificationRule>, List<Map<String, dynamic>>>(notificationRules, (value) => pulumi.Input.encodeList<AlertNotificationRule, Map<String, dynamic>>(value, (value) => value.toMap())),
      'notificationsEnabled': ?notificationsEnabled,
      'profileId': ?profileId,
      'region': ?region,
      'rule': ?pulumi.Input.mapOptionalInputValue<AlertRule, Map<String, dynamic>>(rule, (value) => value.toMap()),
      'spaceId': ?spaceId,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory AlertState.fromMap(Map<String, dynamic> map) {
    return AlertState(
      alertId: (() { final guardedValue = map['alertId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      arn: (() { final guardedValue = map['arn']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      description: (() { final guardedValue = map['description']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      notificationRules: (() { final guardedValue = map['notificationRules']; if (guardedValue == null) return null; return pulumi.Input.fromValue(pulumi.Input.decodeList<AlertNotificationRule>(guardedValue, (value) => AlertNotificationRule.fromMap((value as Map).cast<String, dynamic>()))); })(),
      notificationsEnabled: (() { final guardedValue = map['notificationsEnabled']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      profileId: (() { final guardedValue = map['profileId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      region: (() { final guardedValue = map['region']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      rule: (() { final guardedValue = map['rule']; if (guardedValue == null) return null; return pulumi.Input.fromValue(AlertRule.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      spaceId: (() { final guardedValue = map['spaceId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      tags: (() { final guardedValue = map['tags']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as Map).cast<String, String>()); })(),
      tagsAll: (() { final guardedValue = map['tagsAll']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as Map).cast<String, String>()); })(),
    );
  }
}
