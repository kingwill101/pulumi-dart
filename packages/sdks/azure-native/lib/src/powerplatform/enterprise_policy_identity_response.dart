// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The identity of the EnterprisePolicy.
class const EnterprisePolicyIdentityResponse({
  /// The principal id of EnterprisePolicy identity.
  required final pulumi.Input<String> systemAssignedIdentityPrincipalId,

  /// The tenant id associated with the EnterprisePolicy.
  required final pulumi.Input<String> tenantId,

  /// The type of identity used for the EnterprisePolicy. Currently, the only supported type is 'SystemAssigned', which implicitly creates an identity.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'systemAssignedIdentityPrincipalId': systemAssignedIdentityPrincipalId,
      'tenantId': tenantId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      systemAssignedIdentityPrincipalId: pulumi.decodeInput(
        map['systemAssignedIdentityPrincipalId'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
