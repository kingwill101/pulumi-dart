// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BucketNotificationLambdaFunction({
  /// [Event](http://docs.aws.amazon.com/AmazonS3/latest/dev/NotificationHowTo.html#notification-how-to-event-types-and-destinations) for which to send notifications.
  required final pulumi.Input<List<String>> events,

  /// Object key name prefix.
  final pulumi.Input<String?>? filterPrefix,

  /// Object key name suffix.
  final pulumi.Input<String?>? filterSuffix,

  /// Unique identifier for each of the notification configurations.
  final pulumi.Input<String?>? id,

  /// Lambda function ARN.
  final pulumi.Input<String?>? lambdaFunctionArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'events': events,
      'filterPrefix': ?filterPrefix,
      'filterSuffix': ?filterSuffix,
      'id': ?id,
      'lambdaFunctionArn': ?lambdaFunctionArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      events: pulumi.decodeInput(
        map['events'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      filterPrefix: pulumi.decodeOptionalInput(
        map['filterPrefix'],
        pulumi.decodeString,
      ),
      filterSuffix: pulumi.decodeOptionalInput(
        map['filterSuffix'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      lambdaFunctionArn: pulumi.decodeOptionalInput(
        map['lambdaFunctionArn'],
        pulumi.decodeString,
      ),
    );
  }
}
