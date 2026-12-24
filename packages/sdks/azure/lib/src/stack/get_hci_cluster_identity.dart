// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetHciClusterIdentity({
  /// The Principal ID associated with this Managed Service Identity.
  required final pulumi.Input<String> principalId,

  /// The Tenant ID associated with this Managed Service Identity.
  required final pulumi.Input<String> tenantId,

  /// (Required) The type of Managed Service Identity configured on the Azure Stack HCI Cluster.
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
