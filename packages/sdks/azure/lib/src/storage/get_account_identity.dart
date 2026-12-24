// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAccountIdentity({
  /// A list of User Assigned Managed Identity IDs assigned with the Identity of this Storage Account.
  required final pulumi.Input<List<String>> identityIds,

  /// The Principal ID for the Service Principal associated with the Identity of this Storage Account.
  required final pulumi.Input<String> principalId,

  /// The Tenant ID for the Service Principal associated with the Identity of this Storage Account.
  required final pulumi.Input<String> tenantId,

  /// The type of Managed Service Identity that is configured on this Storage Account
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
