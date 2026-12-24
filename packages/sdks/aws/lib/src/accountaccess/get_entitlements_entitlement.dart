// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_entitlements_entitlement_entitlement.dart';

class const GetEntitlementsEntitlement({
  /// Date and time when the Entitlement was created in RFC 3339 format.
  required final pulumi.Input<String> createdAt,

  /// Service-assigned unique identifier for the Entitlement.
  required final pulumi.Input<String> entitlementId,

  /// Principal-role entitlement configuration. See `entitlements.entitlement` Block below.
  required final pulumi.Input<List<GetEntitlementsEntitlementEntitlement>>
  entitlements,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'entitlementId': entitlementId,
      'entitlements':
          pulumi.Input.mapInputValue<
            List<GetEntitlementsEntitlementEntitlement>,
            List<Map<String, dynamic>>
          >(
            entitlements,
            (value) =>
                pulumi.Input.encodeList<
                  GetEntitlementsEntitlementEntitlement,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      entitlementId: pulumi.decodeInput(
        map['entitlementId'],
        pulumi.decodeString,
      ),
      entitlements: pulumi.decodeInput(
        map['entitlements'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEntitlementsEntitlementEntitlement.fromMap,
        ),
      ),
    );
  }
}
