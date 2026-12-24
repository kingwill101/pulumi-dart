// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Operation status associated with the last patch request
class const OperationStatusPropertiesResponse({
  /// Operation status ID of the last patch request for this connection.
  required final pulumi.Input<String> id,

  /// Message for the operation for the last patch request for this connection.
  required final pulumi.Input<String> message,

  /// Operation status for the last patch request for this connection.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'message': message, 'status': status};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
