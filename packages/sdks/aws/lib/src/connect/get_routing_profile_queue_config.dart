// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRoutingProfileQueueConfig({
  /// Channels agents can handle in the Contact Control Panel (CCP) for this routing profile. Valid values are `VOICE`, `CHAT`, `TASK`.
  required final pulumi.Input<String> channel,

  /// Delay, in seconds, that a contact should be in the queue before they are routed to an available agent
  required final pulumi.Input<int> delay,

  /// Order in which contacts are to be handled for the queue.
  required final pulumi.Input<int> priority,

  /// ARN for the queue.
  required final pulumi.Input<String> queueArn,

  /// Identifier for the queue.
  required final pulumi.Input<String> queueId,

  /// Name for the queue.
  required final pulumi.Input<String> queueName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channel': channel,
      'delay': delay,
      'priority': priority,
      'queueArn': queueArn,
      'queueId': queueId,
      'queueName': queueName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channel: pulumi.decodeInput(map['channel'], pulumi.decodeString),
      delay: pulumi.decodeInput(map['delay'], pulumi.decodeInt),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      queueArn: pulumi.decodeInput(map['queueArn'], pulumi.decodeString),
      queueId: pulumi.decodeInput(map['queueId'], pulumi.decodeString),
      queueName: pulumi.decodeInput(map['queueName'], pulumi.decodeString),
    );
  }
}
