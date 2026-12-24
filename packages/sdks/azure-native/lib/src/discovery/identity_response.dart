// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// For user assigned identity resource property.
class const IdentityResponse({
  /// The client ID of the assigned identity.
  required final pulumi.Input<String> clientId,

  /// The resource ID of the user assigned identity.
  required final pulumi.Input<String> id,

  /// The principal ID of the assigned identity.
  required final pulumi.Input<String> principalId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': clientId,
      'id': id,
      'principalId': principalId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      principalId: pulumi.decodeInput(map['principalId'], pulumi.decodeString),
    );
  }
}
