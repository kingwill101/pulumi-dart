// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SubscriptionRuleCorrelationFilter({
  /// Content type of the message.
  final pulumi.Input<String?>? contentType,

  /// Identifier of the correlation.
  final pulumi.Input<String?>? correlationId,

  /// Application specific label.
  final pulumi.Input<String?>? label,

  /// Identifier of the message.
  final pulumi.Input<String?>? messageId,

  /// A list of user defined properties to be included in the filter. Specified as a map of name/value pairs.
  ///
  /// &gt; **Note:** When creating a subscription rule of type `CorrelationFilter` at least one property must be set in the `correlationFilter` block.
  final pulumi.Input<Map<String, String>?>? properties,

  /// Address of the queue to reply to.
  final pulumi.Input<String?>? replyTo,

  /// Session identifier to reply to.
  final pulumi.Input<String?>? replyToSessionId,

  /// Session identifier.
  final pulumi.Input<String?>? sessionId,

  /// Address to send to.
  final pulumi.Input<String?>? to,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentType': ?contentType,
      'correlationId': ?correlationId,
      'label': ?label,
      'messageId': ?messageId,
      'properties': ?properties,
      'replyTo': ?replyTo,
      'replyToSessionId': ?replyToSessionId,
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
      sessionId: pulumi.decodeOptionalInput(
        map['sessionId'],
        pulumi.decodeString,
      ),
      to: pulumi.decodeOptionalInput(map['to'], pulumi.decodeString),
    );
  }
}
