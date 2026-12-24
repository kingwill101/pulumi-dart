// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// List of provisioning errors for a http route config object
class const HttpRouteProvisioningErrorsResponse({
  /// Description or error message
  required final pulumi.Input<String> message,

  /// Timestamp error occured at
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
