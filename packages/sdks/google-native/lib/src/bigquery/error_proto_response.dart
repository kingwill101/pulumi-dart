// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ErrorProtoResponse({
  /// Debugging information. This property is internal to Google and should not be used.
  required final pulumi.Input<String> debugInfo,

  /// Specifies where the error occurred, if present.
  required final pulumi.Input<String> location,

  /// A human-readable description of the error.
  required final pulumi.Input<String> message,

  /// A short error code that summarizes the error.
  required final pulumi.Input<String> reason,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'debugInfo': debugInfo,
      'location': location,
      'message': message,
      'reason': reason,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      debugInfo: pulumi.decodeInput(map['debugInfo'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      reason: pulumi.decodeInput(map['reason'], pulumi.decodeString),
    );
  }
}
