// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The state of managed private endpoint connection.
class const ManagedPrivateEndpointConnectionStateResponse({
  /// Gets or sets the reason for approval/rejection of the connection.
  required final pulumi.Input<String> description,

  /// The approval/rejection status of managed private endpoint connection.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'description': description, 'status': status};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
