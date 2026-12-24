// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_r2_bucket_event_notification_rule.dart';

/// Result data returned by getR2BucketEventNotification.
class const GetR2BucketEventNotificationResult({
  /// Cloudflare account ID that owns the R2 resource.
  final String? accountId,

  /// Name of the bucket.
  final String? bucketName,

  /// ID of the Cloudflare Queue that receives notifications for matching R2 object events.
  final String? queueId,

  /// Name of the queue.
  final String? queueName,
  final List<GetR2BucketEventNotificationRule>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'bucketName': ?bucketName,
      'queueId': ?queueId,
      'queueName': ?queueName,
      'rules': ?switch (rules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetR2BucketEventNotificationRule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      bucketName: pulumi.decodeOptional(map['bucketName'], pulumi.decodeString),
      queueId: pulumi.decodeOptional(map['queueId'], pulumi.decodeString),
      queueName: pulumi.decodeOptional(map['queueName'], pulumi.decodeString),
      rules: pulumi.decodeOptional(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetR2BucketEventNotificationRule.fromMap,
        ),
      ),
    );
  }
}
