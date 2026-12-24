// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_notification_lambda_function.dart';
import 'bucket_notification_queue.dart';
import 'bucket_notification_topic.dart';

/// Input properties used for looking up and filtering BucketNotification resources.
class const BucketNotificationState({
  /// Name of the bucket for notification configuration.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? bucket,

  /// Whether to enable Amazon EventBridge notifications. Defaults to `false`.
  final pulumi.Input<bool?>? eventbridge,

  /// Notification configuration to a Lambda Function. See below.
  final pulumi.Input<List<BucketNotificationLambdaFunction>?>? lambdaFunctions,

  /// Notification configuration to SQS Queue. See below.
  final pulumi.Input<List<BucketNotificationQueue>?>? queues,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Notification configuration to SNS Topic. See below.
  final pulumi.Input<List<BucketNotificationTopic>?>? topics,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': ?bucket,
      'eventbridge': ?eventbridge,
      'lambdaFunctions':
          ?pulumi.Input.mapOptionalInputValue<
            List<BucketNotificationLambdaFunction>,
            List<Map<String, dynamic>>
          >(
            lambdaFunctions,
            (value) =>
                pulumi.Input.encodeList<
                  BucketNotificationLambdaFunction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'queues':
          ?pulumi.Input.mapOptionalInputValue<
            List<BucketNotificationQueue>,
            List<Map<String, dynamic>>
          >(
            queues,
            (value) =>
                pulumi.Input.encodeList<
                  BucketNotificationQueue,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'topics':
          ?pulumi.Input.mapOptionalInputValue<
            List<BucketNotificationTopic>,
            List<Map<String, dynamic>>
          >(
            topics,
            (value) =>
                pulumi.Input.encodeList<
                  BucketNotificationTopic,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeOptionalInput(map['bucket'], pulumi.decodeString),
      eventbridge: pulumi.decodeOptionalInput(
        map['eventbridge'],
        pulumi.decodeBool,
      ),
      lambdaFunctions: pulumi.decodeOptionalInput(
        map['lambdaFunctions'],
        (value) => pulumi.decodeObjectList(
          value,
          BucketNotificationLambdaFunction.fromMap,
        ),
      ),
      queues: pulumi.decodeOptionalInput(
        map['queues'],
        (value) =>
            pulumi.decodeObjectList(value, BucketNotificationQueue.fromMap),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      topics: pulumi.decodeOptionalInput(
        map['topics'],
        (value) =>
            pulumi.decodeObjectList(value, BucketNotificationTopic.fromMap),
      ),
    );
  }
}
