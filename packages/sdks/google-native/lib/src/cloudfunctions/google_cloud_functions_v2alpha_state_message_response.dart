// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Informational messages about the state of the Cloud Function or Operation.
class const GoogleCloudFunctionsV2alphaStateMessageResponse({
  /// The message.
  required final pulumi.Input<String> message,

  /// Severity of the state message.
  required final pulumi.Input<String> severity,

  /// One-word CamelCase type of the state message.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'message': message,
      'severity': severity,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      severity: pulumi.decodeInput(map['severity'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
