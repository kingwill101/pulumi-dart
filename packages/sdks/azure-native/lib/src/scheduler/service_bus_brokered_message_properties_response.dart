// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceBusBrokeredMessagePropertiesResponse({
  /// Gets or sets the content type.
  final pulumi.Input<String?>? contentType,

  /// Gets or sets the correlation ID.
  final pulumi.Input<String?>? correlationId,

  /// Gets or sets the force persistence.
  final pulumi.Input<bool?>? forcePersistence,

  /// Gets or sets the label.
  final pulumi.Input<String?>? label,

  /// Gets or sets the message ID.
  final pulumi.Input<String?>? messageId,

  /// Gets or sets the partition key.
  final pulumi.Input<String?>? partitionKey,

  /// Gets or sets the reply to.
  final pulumi.Input<String?>? replyTo,

  /// Gets or sets the reply to session ID.
  final pulumi.Input<String?>? replyToSessionId,

  /// Gets or sets the scheduled enqueue time UTC.
  final pulumi.Input<String?>? scheduledEnqueueTimeUtc,

  /// Gets or sets the session ID.
  final pulumi.Input<String?>? sessionId,

  /// Gets or sets the time to live.
  final pulumi.Input<String?>? timeToLive,

  /// Gets or sets the to.
  final pulumi.Input<String?>? to,

  /// Gets or sets the via partition key.
  final pulumi.Input<String?>? viaPartitionKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentType': ?contentType,
      'correlationId': ?correlationId,
      'forcePersistence': ?forcePersistence,
      'label': ?label,
      'messageId': ?messageId,
      'partitionKey': ?partitionKey,
      'replyTo': ?replyTo,
      'replyToSessionId': ?replyToSessionId,
      'scheduledEnqueueTimeUtc': ?scheduledEnqueueTimeUtc,
      'sessionId': ?sessionId,
      'timeToLive': ?timeToLive,
      'to': ?to,
      'viaPartitionKey': ?viaPartitionKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentType: pulumi.decodeOptionalInput(
        map['contentType'],
        pulumi.decodeString,
      ),
      correlationId: pulumi.decodeOptionalInput(
        map['correlationId'],
        pulumi.decodeString,
      ),
      forcePersistence: pulumi.decodeOptionalInput(
        map['forcePersistence'],
        pulumi.decodeBool,
      ),
      label: pulumi.decodeOptionalInput(map['label'], pulumi.decodeString),
      messageId: pulumi.decodeOptionalInput(
        map['messageId'],
        pulumi.decodeString,
      ),
      partitionKey: pulumi.decodeOptionalInput(
        map['partitionKey'],
        pulumi.decodeString,
      ),
      replyTo: pulumi.decodeOptionalInput(map['replyTo'], pulumi.decodeString),
      replyToSessionId: pulumi.decodeOptionalInput(
        map['replyToSessionId'],
        pulumi.decodeString,
      ),
      scheduledEnqueueTimeUtc: pulumi.decodeOptionalInput(
        map['scheduledEnqueueTimeUtc'],
        pulumi.decodeString,
      ),
      sessionId: pulumi.decodeOptionalInput(
        map['sessionId'],
        pulumi.decodeString,
      ),
      timeToLive: pulumi.decodeOptionalInput(
        map['timeToLive'],
        pulumi.decodeString,
      ),
      to: pulumi.decodeOptionalInput(map['to'], pulumi.decodeString),
      viaPartitionKey: pulumi.decodeOptionalInput(
        map['viaPartitionKey'],
        pulumi.decodeString,
      ),
    );
  }
}
