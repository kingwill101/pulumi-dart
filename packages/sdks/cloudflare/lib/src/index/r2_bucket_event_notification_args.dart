// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'r2_bucket_event_notification_rule.dart';

/// {@template pulumi_index_r2_bucket_event_notification_r2_bucket_event_notification_args_doc}
/// The set of arguments for R2BucketEventNotification.
/// {@endtemplate}
/// {@macro pulumi_index_r2_bucket_event_notification_r2_bucket_event_notification_args_doc}
class const R2BucketEventNotificationArgs({
  /// Cloudflare account ID that owns the R2 resource.
  required final pulumi.Input<String> accountId,

  /// Name of the bucket.
  required final pulumi.Input<String> bucketName,

  /// Jurisdiction of the bucket
  final pulumi.Input<String?>? jurisdiction,

  /// ID of the Cloudflare Queue that receives notifications for matching R2 object events.
  required final pulumi.Input<String> queueId,

  /// Array of rules to drive notifications.
  required final pulumi.Input<List<R2BucketEventNotificationRule>> rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'bucketName': bucketName,
      'jurisdiction': ?jurisdiction,
      'queueId': queueId,
      'rules':
          pulumi.Input.mapInputValue<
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
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      bucketName: pulumi.decodeInput(map['bucketName'], pulumi.decodeString),
      jurisdiction: pulumi.decodeOptionalInput(
        map['jurisdiction'],
        pulumi.decodeString,
      ),
      queueId: pulumi.decodeInput(map['queueId'], pulumi.decodeString),
      rules: pulumi.decodeInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          R2BucketEventNotificationRule.fromMap,
        ),
      ),
    );
  }
}
