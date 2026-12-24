// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetProjectEnvironmentTypeIdentity({
  /// The list of User Assigned Managed Identity IDs assigned to this Dev Center Project Environment Type.
  required final pulumi.Input<List<String>> identityIds,

  /// The Principal ID of the System Assigned Managed Service Identity that is configured on this Dev Center Project Environment Type.
  required final pulumi.Input<String> principalId,

  /// The Tenant ID of the System Assigned Managed Service Identity that is configured on this Dev Center Project Environment Type.
  required final pulumi.Input<String> tenantId,

  /// The type of Managed Service Identity that is configured on this Dev Center Project Environment Type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityIds': identityIds,
      'principalId': principalId,
      'tenantId': tenantId,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityIds: pulumi.decodeInput(
        map['identityIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      principalId: pulumi.decodeInput(map['principalId'], pulumi.decodeString),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
