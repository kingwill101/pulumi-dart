// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Error definition for managed integration runtime.
class const ManagedIntegrationRuntimeErrorResponse({
  /// Error code.
  required final pulumi.Input<String> code,

  /// Error message.
  required final pulumi.Input<String> message,

  /// Managed integration runtime error parameters.
  required final pulumi.Input<List<String>> parameters,

  /// The time when the error occurred.
  required final pulumi.Input<String> time,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': code,
      'message': message,
      'parameters': parameters,
      'time': time,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      parameters: pulumi.decodeInput(
        map['parameters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      time: pulumi.decodeInput(map['time'], pulumi.decodeString),
    );
  }
}
