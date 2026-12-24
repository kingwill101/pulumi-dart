// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServerIdentity({
  /// The ID of the System Managed Service Principal assigned to the PostgreSQL Server.
  required final pulumi.Input<String> principalId,

  /// The ID of the Tenant of the System Managed Service Principal assigned to the PostgreSQL Server.
  required final pulumi.Input<String> tenantId,

  /// The identity type of the Managed Identity assigned to the PostgreSQL Server.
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
