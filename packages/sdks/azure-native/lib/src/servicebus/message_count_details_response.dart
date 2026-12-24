// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Message Count Details.
class const MessageCountDetailsResponse({
  /// Number of active messages in the queue, topic, or subscription.
  required final pulumi.Input<double> activeMessageCount,

  /// Number of messages that are dead lettered.
  required final pulumi.Input<double> deadLetterMessageCount,

  /// Number of scheduled messages.
  required final pulumi.Input<double> scheduledMessageCount,

  /// Number of messages transferred into dead letters.
  required final pulumi.Input<double> transferDeadLetterMessageCount,

  /// Number of messages transferred to another queue, topic, or subscription.
  required final pulumi.Input<double> transferMessageCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeMessageCount': activeMessageCount,
      'deadLetterMessageCount': deadLetterMessageCount,
      'scheduledMessageCount': scheduledMessageCount,
      'transferDeadLetterMessageCount': transferDeadLetterMessageCount,
      'transferMessageCount': transferMessageCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeMessageCount: pulumi.decodeInput(
        map['activeMessageCount'],
        pulumi.decodeNumber,
      ),
      deadLetterMessageCount: pulumi.decodeInput(
        map['deadLetterMessageCount'],
        pulumi.decodeNumber,
      ),
      scheduledMessageCount: pulumi.decodeInput(
        map['scheduledMessageCount'],
        pulumi.decodeNumber,
      ),
      transferDeadLetterMessageCount: pulumi.decodeInput(
        map['transferDeadLetterMessageCount'],
        pulumi.decodeNumber,
      ),
      transferMessageCount: pulumi.decodeInput(
        map['transferMessageCount'],
        pulumi.decodeNumber,
      ),
    );
  }
}
