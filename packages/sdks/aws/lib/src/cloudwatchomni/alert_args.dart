// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'alert_notification_rule.dart';
import 'alert_rule.dart';

/// {@template pulumi_cloudwatchomni_alert_alert_args_doc}
/// The set of arguments for Alert.
/// {@endtemplate}
/// {@macro pulumi_cloudwatchomni_alert_alert_args_doc}
class AlertArgs {
  /// Description of the alert. Removing the description replaces the alert, because the service does not support clearing it.
  final pulumi.Input<String?>? description;
  /// Name of the alert. Must be 1-256 characters. Names don't have to be unique within a space.
  final pulumi.Input<String?>? name;
  /// One or more rules that determine when and where notifications are sent. See below.
  final pulumi.Input<List<AlertNotificationRule>?>? notificationRules;
  /// Whether notifications are enabled for the alert. Defaults to `true`.
  final pulumi.Input<bool?>? notificationsEnabled;
  /// ID of the access profile the alert uses to evaluate its query and send notifications. The access profile must have an access grant that lets alerts assume it: principal type `ALERT` with the custom action `cloudwatch:AssumeAccessProfile` (see `aws.cloudwatchomni.AccessGrant`).
  final pulumi.Input<String> profileId;
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region;
  /// Rule that defines how the alert is evaluated. See below.
  final pulumi.Input<AlertRule> rule;
  /// ID of the space that contains the alert.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String> spaceId;
  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Creates a new [AlertArgs].
  /// [description] Description of the alert. Removing the description replaces the alert, because the service does not support clearing it.
  /// [name] Name of the alert. Must be 1-256 characters. Names don't have to be unique within a space.
  /// [notificationRules] One or more rules that determine when and where notifications are sent. See below.
  /// [notificationsEnabled] Whether notifications are enabled for the alert. Defaults to `true`.
  /// [profileId] ID of the access profile the alert uses to evaluate its query and send notifications. The access profile must have an access grant that lets alerts assume it: principal type `ALERT` with the custom action `cloudwatch:AssumeAccessProfile` (see `aws.cloudwatchomni.AccessGrant`).
  /// [region] Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  /// [rule] Rule that defines how the alert is evaluated. See below.
  /// [spaceId] ID of the space that contains the alert.
  /// [tags] Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  const AlertArgs({
    this.description,
    this.name,
    this.notificationRules,
    this.notificationsEnabled,
    required this.profileId,
    this.region,
    required this.rule,
    required this.spaceId,
    this.tags,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': ?name,
      'notificationRules': ?pulumi.Input.mapOptionalInputValue<List<AlertNotificationRule>, List<Map<String, dynamic>>>(notificationRules, (value) => pulumi.Input.encodeList<AlertNotificationRule, Map<String, dynamic>>(value, (value) => value.toMap())),
      'notificationsEnabled': ?notificationsEnabled,
      'profileId': profileId,
      'region': ?region,
      'rule': pulumi.Input.mapInputValue<AlertRule, Map<String, dynamic>>(rule, (value) => value.toMap()),
      'spaceId': spaceId,
      'tags': ?tags,
    };
  }

  factory AlertArgs.fromMap(Map<String, dynamic> map) {
    return AlertArgs(
      description: (() { final guardedValue = map['description']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      notificationRules: (() { final guardedValue = map['notificationRules']; if (guardedValue == null) return null; return pulumi.Input.fromValue(pulumi.Input.decodeList<AlertNotificationRule>(guardedValue, (value) => AlertNotificationRule.fromMap((value as Map).cast<String, dynamic>()))); })(),
      notificationsEnabled: (() { final guardedValue = map['notificationsEnabled']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      profileId: pulumi.Input.fromValue(map['profileId'] as String),
      region: (() { final guardedValue = map['region']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      rule: pulumi.Input.fromValue(AlertRule.fromMap((map['rule']! as Map).cast<String, dynamic>())),
      spaceId: pulumi.Input.fromValue(map['spaceId'] as String),
      tags: (() { final guardedValue = map['tags']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as Map).cast<String, String>()); })(),
    );
  }
}
