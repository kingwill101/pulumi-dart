// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Outstanding conditions that will need to be resolved.
class const ConditionResponse({
  /// The issue requiring attention.
  required final pulumi.Input<String> message,

  /// The time when the condition was raised.
  required final pulumi.Input<String> timestamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'message': message, 'timestamp': timestamp};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      timestamp: pulumi.decodeInput(map['timestamp'], pulumi.decodeString),
    );
  }
}
