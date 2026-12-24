// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The details of the user-assigned managed identity assigned to an App.
class const UserAssignedManagedIdentityResponse({
  /// Client Id of user-assigned managed identity.
  required final pulumi.Input<String> clientId,

  /// Principal Id of user-assigned managed identity.
  required final pulumi.Input<String> principalId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'clientId': clientId, 'principalId': principalId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      principalId: pulumi.decodeInput(map['principalId'], pulumi.decodeString),
    );
  }
}
