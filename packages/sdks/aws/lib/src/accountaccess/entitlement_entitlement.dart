// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'entitlement_entitlement_principal_role.dart';

class const EntitlementEntitlement({
  /// Principal role entitlement configuration. See `entitlement.principal_role` Block below.
  final pulumi.Input<EntitlementEntitlementPrincipalRole?>? principalRole,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'principalRole':
          ?pulumi.Input.mapOptionalInputValue<
            EntitlementEntitlementPrincipalRole,
            Map<String, dynamic>
          >(principalRole, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      principalRole: pulumi.decodeOptionalObjectInput(
        map['principalRole'],
        EntitlementEntitlementPrincipalRole.fromMap,
      ),
    );
  }
}
