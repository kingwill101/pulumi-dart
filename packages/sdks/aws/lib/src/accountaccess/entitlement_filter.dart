// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'entitlement_filter_principal_role.dart';

class const EntitlementFilter({
  /// Principal role entitlement configuration. See `entitlement.principal_role` Block below.
  final pulumi.Input<EntitlementFilterPrincipalRole?>? principalRole,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'principalRole':
          ?pulumi.Input.mapOptionalInputValue<
            EntitlementFilterPrincipalRole,
            Map<String, dynamic>
          >(principalRole, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      principalRole: pulumi.decodeOptionalObjectInput(
        map['principalRole'],
        EntitlementFilterPrincipalRole.fromMap,
      ),
    );
  }
}
