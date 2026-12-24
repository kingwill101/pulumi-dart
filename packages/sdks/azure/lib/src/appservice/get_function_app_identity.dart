// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFunctionAppIdentity({
  /// A list of User Assigned Identity IDs assigned to the Function App.
  required final pulumi.Input<List<String>> identityIds,

  /// The ID of the Managed Identity assigned to the Function App.
  required final pulumi.Input<String> principalId,

  /// The ID of the Tenant where the Managed Identity assigned to the Function App is located.
  required final pulumi.Input<String> tenantId,

  /// The identity type of the Managed Identity assigned to the Function App.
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
