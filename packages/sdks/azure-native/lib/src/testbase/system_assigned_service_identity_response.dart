// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Managed service identity (either system assigned, or none)
class const SystemAssignedServiceIdentityResponse({
  /// The service principal ID of the system assigned identity. This property will only be provided for a system assigned identity.
  required final pulumi.Input<String> principalId,

  /// The tenant ID of the system assigned identity. This property will only be provided for a system assigned identity.
  required final pulumi.Input<String> tenantId,

  /// Type of managed service identity (either system assigned, or none).
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'principalId': principalId,
      'tenantId': tenantId,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      principalId: pulumi.decodeInput(map['principalId'], pulumi.decodeString),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
