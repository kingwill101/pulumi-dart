// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The status of an Azure resource at the time the operation was called.
class const StatusResponse({
  /// The short label for the status.
  required final pulumi.Input<String> displayStatus,

  /// The detailed message for the status, including alerts and error messages.
  required final pulumi.Input<String> message,

  /// The timestamp when the status was changed to the current value.
  required final pulumi.Input<String> timestamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayStatus': displayStatus,
      'message': message,
      'timestamp': timestamp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayStatus: pulumi.decodeInput(
        map['displayStatus'],
        pulumi.decodeString,
      ),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      timestamp: pulumi.decodeInput(map['timestamp'], pulumi.decodeString),
    );
  }
}
