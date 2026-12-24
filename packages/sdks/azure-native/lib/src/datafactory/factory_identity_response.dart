// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Identity properties of the factory resource.
class const FactoryIdentityResponse({
  /// The principal id of the identity.
  required final pulumi.Input<String> principalId,

  /// The client tenant id of the identity.
  required final pulumi.Input<String> tenantId,

  /// The identity type.
  required final pulumi.Input<String> type,

  /// List of user assigned identities for the factory.
  final pulumi.Input<dynamic>? userAssignedIdentities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'principalId': principalId,
      'tenantId': tenantId,
      'type': type,
      'userAssignedIdentities': ?userAssignedIdentities,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      principalId: pulumi.decodeInput(map['principalId'], pulumi.decodeString),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userAssignedIdentities: pulumi.decodeOptionalInput(
        map['userAssignedIdentities'],
        (value) => value,
      ),
    );
  }
}
