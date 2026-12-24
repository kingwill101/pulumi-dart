// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alert_notification_rule.dart';
import 'alert_rule.dart';

/// {@template pulumi_cloudwatchomni_alert_alert_args_doc}
/// The set of arguments for Alert.
/// {@endtemplate}
/// {@macro pulumi_cloudwatchomni_alert_alert_args_doc}
class const AlertArgs({
  /// Description of the alert. Removing the description replaces the alert, because the service does not support clearing it.
  final pulumi.Input<String?>? description,

  /// Name of the alert. Must be 1-256 characters. Names don't have to be unique within a space.
  final pulumi.Input<String?>? name,

  /// One or more rules that determine when and where notifications are sent. See below.
  final pulumi.Input<List<AlertNotificationRule>?>? notificationRules,

  /// Whether notifications are enabled for the alert. Defaults to `true`.
  final pulumi.Input<bool?>? notificationsEnabled,

  /// ID of the access profile the alert uses to evaluate its query and send notifications. The access profile must have an access grant that lets alerts assume it: principal type `ALERT` with the custom action `cloudwatch:AssumeAccessProfile` (see `aws.cloudwatchomni.AccessGrant`).
  required final pulumi.Input<String> profileId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Rule that defines how the alert is evaluated. See below.
  required final pulumi.Input<AlertRule> rule,

  /// ID of the space that contains the alert.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> spaceId,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': ?name,
      'notificationRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<AlertNotificationRule>,
            List<Map<String, dynamic>>
          >(
            notificationRules,
            (value) =>
                pulumi.Input.encodeList<
                  AlertNotificationRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'notificationsEnabled': ?notificationsEnabled,
      'profileId': profileId,
      'region': ?region,
      'rule': pulumi.Input.mapInputValue<AlertRule, Map<String, dynamic>>(
        rule,
        (value) => value.toMap(),
      ),
      'spaceId': spaceId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      notificationRules: pulumi.decodeOptionalInput(
        map['notificationRules'],
        (value) =>
            pulumi.decodeObjectList(value, AlertNotificationRule.fromMap),
      ),
      notificationsEnabled: pulumi.decodeOptionalInput(
        map['notificationsEnabled'],
        pulumi.decodeBool,
      ),
      profileId: pulumi.decodeInput(map['profileId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      rule: pulumi.decodeObjectInput(map['rule'], AlertRule.fromMap),
      spaceId: pulumi.decodeInput(map['spaceId'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
