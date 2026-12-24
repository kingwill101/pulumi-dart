// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetBucketNotificationQueue({
  /// [Events](https://docs.aws.amazon.com/AmazonS3/latest/userguide/notification-how-to-event-types-and-destinations.html) for which Amazon S3 sends notifications.
  required final pulumi.Input<List<String>> events,

  /// Object key name prefix.
  required final pulumi.Input<String> filterPrefix,

  /// Object key name suffix.
  required final pulumi.Input<String> filterSuffix,

  /// Unique identifier for the notification configuration.
  required final pulumi.Input<String> id,

  /// ARN of the SQS queue.
  required final pulumi.Input<String> queueArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'events': events,
      'filterPrefix': filterPrefix,
      'filterSuffix': filterSuffix,
      'id': id,
      'queueArn': queueArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      events: pulumi.decodeInput(
        map['events'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      filterPrefix: pulumi.decodeInput(
        map['filterPrefix'],
        pulumi.decodeString,
      ),
      filterSuffix: pulumi.decodeInput(
        map['filterSuffix'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      queueArn: pulumi.decodeInput(map['queueArn'], pulumi.decodeString),
    );
  }
}
