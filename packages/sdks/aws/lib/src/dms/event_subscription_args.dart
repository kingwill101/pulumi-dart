// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dms_event_subscription_event_subscription_args_doc}
/// The set of arguments for EventSubscription.
/// {@endtemplate}
/// {@macro pulumi_dms_event_subscription_event_subscription_args_doc}
class const EventSubscriptionArgs({
  /// Whether the event subscription should be enabled.
  final pulumi.Input<bool?>? enabled,

  /// List of event categories to listen for, see `DescribeEventCategories` for a canonical list.
  required final pulumi.Input<List<String>> eventCategories,

  /// Name of event subscription.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// SNS topic ARN to send events on.
  required final pulumi.Input<String> snsTopicArn,

  /// IDs of sources to listen to. If you don't specify a value, notifications are provided for all sources.
  final pulumi.Input<List<String>?>? sourceIds,

  /// Type of source for events. Valid values: `replication-instance` or `replication-task`
  required final pulumi.Input<String> sourceType,

  /// Map of resource tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'eventCategories': eventCategories,
      'name': ?name,
      'region': ?region,
      'snsTopicArn': snsTopicArn,
      'sourceIds': ?sourceIds,
      'sourceType': sourceType,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      eventCategories: pulumi.decodeInput(
        map['eventCategories'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      snsTopicArn: pulumi.decodeInput(map['snsTopicArn'], pulumi.decodeString),
      sourceIds: pulumi.decodeOptionalInput(
        map['sourceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sourceType: pulumi.decodeInput(map['sourceType'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
