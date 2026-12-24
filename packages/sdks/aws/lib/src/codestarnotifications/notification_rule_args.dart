// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'notification_rule_target.dart';

/// {@template pulumi_codestarnotifications_notification_rule_notification_rule_args_doc}
/// The set of arguments for NotificationRule.
/// {@endtemplate}
/// {@macro pulumi_codestarnotifications_notification_rule_notification_rule_args_doc}
class const NotificationRuleArgs({
  /// The level of detail to include in the notifications for this resource. Possible values are `BASIC` and `FULL`.
  required final pulumi.Input<String> detailType,

  /// A list of event types associated with this notification rule.
  /// For list of allowed events see [here](https://docs.aws.amazon.com/codestar-notifications/latest/userguide/concepts.html#concepts-api).
  required final pulumi.Input<List<String>> eventTypeIds,

  /// The name of notification rule.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The ARN of the resource to associate with the notification rule.
  required final pulumi.Input<String> resource,

  /// The status of the notification rule. Possible values are `ENABLED` and `DISABLED`, default is `ENABLED`.
  final pulumi.Input<String?>? status,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Configuration blocks containing notification target information. Can be specified multiple times. At least one target must be specified on creation.
  final pulumi.Input<List<NotificationRuleTarget>?>? targets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'detailType': detailType,
      'eventTypeIds': eventTypeIds,
      'name': ?name,
      'region': ?region,
      'resource': resource,
      'status': ?status,
      'tags': ?tags,
      'targets':
          ?pulumi.Input.mapOptionalInputValue<
            List<NotificationRuleTarget>,
            List<Map<String, dynamic>>
          >(
            targets,
            (value) =>
                pulumi.Input.encodeList<
                  NotificationRuleTarget,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      detailType: pulumi.decodeInput(map['detailType'], pulumi.decodeString),
      eventTypeIds: pulumi.decodeInput(
        map['eventTypeIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resource: pulumi.decodeInput(map['resource'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targets: pulumi.decodeOptionalInput(
        map['targets'],
        (value) =>
            pulumi.decodeObjectList(value, NotificationRuleTarget.fromMap),
      ),
    );
  }
}
