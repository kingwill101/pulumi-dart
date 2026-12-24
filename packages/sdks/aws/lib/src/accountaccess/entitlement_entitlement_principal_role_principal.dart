// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'entitlement_entitlement_principal_role_principal_identity_center.dart';

class const EntitlementEntitlementPrincipalRolePrincipal({
  /// IAM Identity Center principal configuration. See `entitlement.principal_role.principal.identity_center` Block below.
  final pulumi.Input<
    EntitlementEntitlementPrincipalRolePrincipalIdentityCenter?
  >?
  identityCenter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityCenter':
          ?pulumi.Input.mapOptionalInputValue<
            EntitlementEntitlementPrincipalRolePrincipalIdentityCenter,
            Map<String, dynamic>
          >(identityCenter, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityCenter: pulumi.decodeOptionalObjectInput(
        map['identityCenter'],
        EntitlementEntitlementPrincipalRolePrincipalIdentityCenter.fromMap,
      ),
    );
  }
}
