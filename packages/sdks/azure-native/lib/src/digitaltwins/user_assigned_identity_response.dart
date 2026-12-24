// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The information about the user assigned identity.
class const UserAssignedIdentityResponse({
  /// The client id of the User Assigned Identity Resource.
  required final pulumi.Input<String> clientId,

  /// The object id of the User Assigned Identity Resource.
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
