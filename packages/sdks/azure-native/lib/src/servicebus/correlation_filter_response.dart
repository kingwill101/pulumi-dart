// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents the correlation filter expression.
class CorrelationFilterResponse {
  /// Content type of the message.
  final pulumi.Input<String?>? contentType;

  /// Identifier of the correlation.
  final pulumi.Input<String?>? correlationId;

  /// Application specific label.
  final pulumi.Input<String?>? label;

  /// Identifier of the message.
  final pulumi.Input<String?>? messageId;

  /// dictionary object for custom filters
  final pulumi.Input<Map<String, String>?>? properties;

  /// Address of the queue to reply to.
  final pulumi.Input<String?>? replyTo;

  /// Session identifier to reply to.
  final pulumi.Input<String?>? replyToSessionId;

  /// Value that indicates whether the rule action requires preprocessing.
  final pulumi.Input<bool?>? requiresPreprocessing;

  /// Session identifier.
  final pulumi.Input<String?>? sessionId;

  /// Address to send to.
  final pulumi.Input<String?>? to;

  /// Creates a new [CorrelationFilterResponse].
  /// [contentType] Content type of the message.
  /// [correlationId] Identifier of the correlation.
  /// [label] Application specific label.
  /// [messageId] Identifier of the message.
  /// [properties] dictionary object for custom filters
  /// [replyTo] Address of the queue to reply to.
  /// [replyToSessionId] Session identifier to reply to.
  /// [requiresPreprocessing] Value that indicates whether the rule action requires preprocessing.
  /// [sessionId] Session identifier.
  /// [to] Address to send to.
  new({
    this.contentType,
    this.correlationId,
    this.label,
    this.messageId,
    this.properties,
    this.replyTo,
    this.replyToSessionId,
    pulumi.Input<bool?>? requiresPreprocessing,
    this.sessionId,
    this.to,
  }) : requiresPreprocessing =
           requiresPreprocessing ?? pulumi.Input.fromValue(true);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentType': ?contentType,
      'correlationId': ?correlationId,
      'label': ?label,
      'messageId': ?messageId,
      'properties': ?properties,
      'replyTo': ?replyTo,
      'replyToSessionId': ?replyToSessionId,
      'requiresPreprocessing': ?requiresPreprocessing,
      'sessionId': ?sessionId,
      'to': ?to,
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
      label: pulumi.decodeOptionalInput(map['label'], pulumi.decodeString),
      messageId: pulumi.decodeOptionalInput(
        map['messageId'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      replyTo: pulumi.decodeOptionalInput(map['replyTo'], pulumi.decodeString),
      replyToSessionId: pulumi.decodeOptionalInput(
        map['replyToSessionId'],
        pulumi.decodeString,
      ),
      requiresPreprocessing: pulumi.decodeOptionalInput(
        map['requiresPreprocessing'],
        pulumi.decodeBool,
      ),
      sessionId: pulumi.decodeOptionalInput(
        map['sessionId'],
        pulumi.decodeString,
      ),
      to: pulumi.decodeOptionalInput(map['to'], pulumi.decodeString),
    );
  }
}
