// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Metadata of user assigned identity.
class const UserAssignedIdentityResponse({
  /// Client Id of user assigned identity
  required final pulumi.Input<String> clientId,

  /// Principal Id of user assigned identity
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
