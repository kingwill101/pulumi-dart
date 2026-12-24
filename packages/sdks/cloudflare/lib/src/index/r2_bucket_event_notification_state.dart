// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'r2_bucket_event_notification_rule.dart';

/// Input properties used for looking up and filtering R2BucketEventNotification resources.
class const R2BucketEventNotificationState({
  /// Cloudflare account ID that owns the R2 resource.
  final pulumi.Input<String?>? accountId,

  /// Name of the bucket.
  final pulumi.Input<String?>? bucketName,

  /// Jurisdiction of the bucket
  final pulumi.Input<String?>? jurisdiction,

  /// ID of the Cloudflare Queue that receives notifications for matching R2 object events.
  final pulumi.Input<String?>? queueId,

  /// Name of the queue.
  final pulumi.Input<String?>? queueName,

  /// Array of rules to drive notifications.
  final pulumi.Input<List<R2BucketEventNotificationRule>?>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'bucketName': ?bucketName,
      'jurisdiction': ?jurisdiction,
      'queueId': ?queueId,
      'queueName': ?queueName,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<R2BucketEventNotificationRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  R2BucketEventNotificationRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      bucketName: pulumi.decodeOptionalInput(
        map['bucketName'],
        pulumi.decodeString,
      ),
      jurisdiction: pulumi.decodeOptionalInput(
        map['jurisdiction'],
        pulumi.decodeString,
      ),
      queueId: pulumi.decodeOptionalInput(map['queueId'], pulumi.decodeString),
      queueName: pulumi.decodeOptionalInput(
        map['queueName'],
        pulumi.decodeString,
      ),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          R2BucketEventNotificationRule.fromMap,
        ),
      ),
    );
  }
}
