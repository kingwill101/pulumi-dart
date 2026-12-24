// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_entitlements_entitlement_entitlement_principal_role_principal_identity_center.dart';

class const GetEntitlementsEntitlementEntitlementPrincipalRolePrincipal({
  /// IAM Identity Center principal. See `entitlements.entitlement.principal_role.principal.identity_center` Block below.
  required final pulumi.Input<
    List<
      GetEntitlementsEntitlementEntitlementPrincipalRolePrincipalIdentityCenter
    >
  >
  identityCenters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityCenters':
          pulumi.Input.mapInputValue<
            List<
              GetEntitlementsEntitlementEntitlementPrincipalRolePrincipalIdentityCenter
            >,
            List<Map<String, dynamic>>
          >(
            identityCenters,
            (value) =>
                pulumi.Input.encodeList<
                  GetEntitlementsEntitlementEntitlementPrincipalRolePrincipalIdentityCenter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityCenters: pulumi.decodeInput(
        map['identityCenters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEntitlementsEntitlementEntitlementPrincipalRolePrincipalIdentityCenter
              .fromMap,
        ),
      ),
    );
  }
}
