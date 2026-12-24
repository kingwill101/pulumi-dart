// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The Managed Identity details for storage account.
class const ManagedIdentityConfigurationResponse({
  /// The objectId of the Managed Identity that is linked to the Managed Storage account.
  required final pulumi.Input<String> principalId,

  /// The tenant Id where the Managed Identity is created.
  required final pulumi.Input<String> tenantId,

  /// The type of Identity created. It can be either SystemAssigned or UserAssigned.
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
