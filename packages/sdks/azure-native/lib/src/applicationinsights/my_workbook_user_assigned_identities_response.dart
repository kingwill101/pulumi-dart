// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Customer Managed Identity
class const MyWorkbookUserAssignedIdentitiesResponse({
  /// The principal ID of resource identity.
  required final pulumi.Input<String> principalId,

  /// The tenant ID of resource.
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
