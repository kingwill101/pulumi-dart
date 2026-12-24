// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A user that can be assigned to a compute instance.
class const AssignedUserResponse({
  /// User’s AAD Object Id.
  required final pulumi.Input<String> objectId,

  /// User’s AAD Tenant Id.
  required final pulumi.Input<String> tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'objectId': objectId, 'tenantId': tenantId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      objectId: pulumi.decodeInput(map['objectId'], pulumi.decodeString),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
    );
  }
}
