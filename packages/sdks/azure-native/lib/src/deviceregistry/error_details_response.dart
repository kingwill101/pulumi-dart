// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the error details properties.
class const ErrorDetailsResponse({
  /// Multi-part error code for classification and root causing of errors (ex: 400.200.100.432).
  required final pulumi.Input<String> code,

  /// Unique identifier for the transaction to aid in debugging.
  required final pulumi.Input<String> correlationId,

  /// Human-readable helpful detailed text context for debugging (ex: “The following mechanisms are supported...”).
  required final pulumi.Input<String> info,

  /// Human-readable helpful error message to provide additional context for error (ex: “Authentication method not supported”).
  required final pulumi.Input<String> message,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': code,
      'correlationId': correlationId,
      'info': info,
      'message': message,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      correlationId: pulumi.decodeInput(
        map['correlationId'],
        pulumi.decodeString,
      ),
      info: pulumi.decodeInput(map['info'], pulumi.decodeString),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
    );
  }
}
