// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Policy that specify the permission allowed to a managed identity
class const StorageDataShareAccessPolicyResponse({
  /// Allowed permissions. Currently, only supported value is Read.
  required final pulumi.Input<String> permission,

  /// The AAD principal ID of the Managed Identity.
  required final pulumi.Input<String> principalId,

  /// The AAD tenant ID of the Managed Identity.
  required final pulumi.Input<String> tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'permission': permission,
      'principalId': principalId,
      'tenantId': tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      permission: pulumi.decodeInput(map['permission'], pulumi.decodeString),
      principalId: pulumi.decodeInput(map['principalId'], pulumi.decodeString),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
    );
  }
}
