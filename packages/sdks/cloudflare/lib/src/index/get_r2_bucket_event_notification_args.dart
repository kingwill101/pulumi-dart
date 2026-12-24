// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_r2_bucket_event_notification_get_r2_bucket_event_notification_args_doc}
/// Arguments for getR2BucketEventNotification.
/// {@endtemplate}
/// {@macro pulumi_index_get_r2_bucket_event_notification_get_r2_bucket_event_notification_args_doc}
class const GetR2BucketEventNotificationArgs({
  /// Cloudflare account ID that owns the R2 resource.
  required final pulumi.Input<String> accountId,

  /// Name of the bucket.
  required final pulumi.Input<String> bucketName,

  /// ID of the Cloudflare Queue that receives notifications for matching R2 object events.
  required final pulumi.Input<String> queueId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'bucketName': bucketName,
      'queueId': queueId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      bucketName: pulumi.decodeInput(map['bucketName'], pulumi.decodeString),
      queueId: pulumi.decodeInput(map['queueId'], pulumi.decodeString),
    );
  }
}
