// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_entitlements_entitlement_entitlement_principal_role.dart';

class const GetEntitlementsEntitlementEntitlement({
  /// Principal-role entitlement configuration. See `entitlements.entitlement.principal_role` Block below.
  required final pulumi.Input<
    List<GetEntitlementsEntitlementEntitlementPrincipalRole>
  >
  principalRoles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'principalRoles':
          pulumi.Input.mapInputValue<
            List<GetEntitlementsEntitlementEntitlementPrincipalRole>,
            List<Map<String, dynamic>>
          >(
            principalRoles,
            (value) =>
                pulumi.Input.encodeList<
                  GetEntitlementsEntitlementEntitlementPrincipalRole,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      principalRoles: pulumi.decodeInput(
        map['principalRoles'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEntitlementsEntitlementEntitlementPrincipalRole.fromMap,
        ),
      ),
    );
  }
}
