// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RoutingProfileQueueConfig({
  /// Channels agents can handle in the Contact Control Panel (CCP) for this routing profile. Valid values are `VOICE`, `CHAT`, `TASK`, and `EMAIL`.
  required final pulumi.Input<String> channel,

  /// Specifies the delay, in seconds, that a contact should be in the queue before they are routed to an available agent
  required final pulumi.Input<int> delay,

  /// Specifies the order in which contacts are to be handled for the queue.
  required final pulumi.Input<int> priority,

  /// ARN for the queue.
  final pulumi.Input<String?>? queueArn,

  /// Specifies the identifier for the queue.
  required final pulumi.Input<String> queueId,

  /// Name for the queue.
  final pulumi.Input<String?>? queueName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channel': channel,
      'delay': delay,
      'priority': priority,
      'queueArn': ?queueArn,
      'queueId': queueId,
      'queueName': ?queueName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channel: pulumi.decodeInput(map['channel'], pulumi.decodeString),
      delay: pulumi.decodeInput(map['delay'], pulumi.decodeInt),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      queueArn: pulumi.decodeOptionalInput(
        map['queueArn'],
        pulumi.decodeString,
      ),
      queueId: pulumi.decodeInput(map['queueId'], pulumi.decodeString),
      queueName: pulumi.decodeOptionalInput(
        map['queueName'],
        pulumi.decodeString,
      ),
    );
  }
}
