// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents the user assigned identity that is contained within the UserAssignedIdentities dictionary on ResourceIdentity
class const UserAssignedResourceIdentityResponse({
  /// The principal id of user assigned identity.
  required final pulumi.Input<String> principalId,

  /// The tenant id of user assigned identity.
  required final pulumi.Input<String> tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'principalId': principalId, 'tenantId': tenantId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      principalId: pulumi.decodeInput(map['principalId'], pulumi.decodeString),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
    );
  }
}
