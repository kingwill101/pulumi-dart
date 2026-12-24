// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the Event-driven transfer options. Event-driven transfers listen to an event stream to transfer updated files.
class const EventStreamResponse({
  /// Specifies the data and time at which Storage Transfer Service stops listening for events from this stream. After this time, any transfers in progress will complete, but no new transfers are initiated.
  required final pulumi.Input<String> eventStreamExpirationTime,

  /// Specifies the date and time that Storage Transfer Service starts listening for events from this stream. If no start time is specified or start time is in the past, Storage Transfer Service starts listening immediately.
  required final pulumi.Input<String> eventStreamStartTime,

  /// Specifies a unique name of the resource such as AWS SQS ARN in the form 'arn:aws:sqs:region:account_id:queue_name', or Pub/Sub subscription resource name in the form 'projects/{project}/subscriptions/{sub}'.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventStreamExpirationTime': eventStreamExpirationTime,
      'eventStreamStartTime': eventStreamStartTime,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventStreamExpirationTime: pulumi.decodeInput(
        map['eventStreamExpirationTime'],
        pulumi.decodeString,
      ),
      eventStreamStartTime: pulumi.decodeInput(
        map['eventStreamStartTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
