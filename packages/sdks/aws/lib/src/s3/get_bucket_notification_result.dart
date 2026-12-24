// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_bucket_notification_lambda_function.dart';
import 'get_bucket_notification_queue.dart';
import 'get_bucket_notification_topic.dart';

/// Result data returned by getBucketNotification.
class const GetBucketNotificationResult({
  final String? bucket,

  /// Whether Amazon EventBridge notifications are enabled on this bucket.
  final bool? eventbridge,

  /// List of Lambda function notification configurations. See `lambdaFunction` below.
  final List<GetBucketNotificationLambdaFunction>? lambdaFunctions,

  /// List of SQS queue notification configurations. See `queue` below.
  final List<GetBucketNotificationQueue>? queues,
  final String? region,

  /// List of SNS topic notification configurations. See `topic` below.
  final List<GetBucketNotificationTopic>? topics,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': ?bucket,
      'eventbridge': ?eventbridge,
      'lambdaFunctions': ?switch (lambdaFunctions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBucketNotificationLambdaFunction,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'queues': ?switch (queues) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBucketNotificationQueue,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'region': ?region,
      'topics': ?switch (topics) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBucketNotificationTopic,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeOptional(map['bucket'], pulumi.decodeString),
      eventbridge: pulumi.decodeOptional(map['eventbridge'], pulumi.decodeBool),
      lambdaFunctions: pulumi.decodeOptional(
        map['lambdaFunctions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBucketNotificationLambdaFunction.fromMap,
        ),
      ),
      queues: pulumi.decodeOptional(
        map['queues'],
        (value) =>
            pulumi.decodeObjectList(value, GetBucketNotificationQueue.fromMap),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      topics: pulumi.decodeOptional(
        map['topics'],
        (value) =>
            pulumi.decodeObjectList(value, GetBucketNotificationTopic.fromMap),
      ),
    );
  }
}
