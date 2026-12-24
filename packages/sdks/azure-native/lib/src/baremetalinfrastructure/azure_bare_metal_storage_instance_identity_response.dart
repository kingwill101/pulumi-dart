// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Identity for Azure Bare Metal Storage Instance.
class const AzureBareMetalStorageInstanceIdentityResponse({
  /// The principal ID of Azure Bare Metal Storage Instance identity. This property will only be provided for a system assigned identity.
  required final pulumi.Input<String> principalId,

  /// The tenant ID associated with the Azure Bare Metal Storage Instance. This property will only be provided for a system assigned identity.
  required final pulumi.Input<String> tenantId,

  /// The type of identity used for the Azure Bare Metal Storage Instance. The type 'SystemAssigned' refers to an implicitly created identity. The type 'None' will remove any identities from the Azure Bare Metal Storage Instance.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'principalId': principalId,
      'tenantId': tenantId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      principalId: pulumi.decodeInput(map['principalId'], pulumi.decodeString),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
