// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_entitlements_filter_principal_role.dart';

class const GetEntitlementsFilter({
  /// principal-to-role filter criteria for narrowing entitlement results. See `filter.principal_role` Block below.
  final pulumi.Input<GetEntitlementsFilterPrincipalRole?>? principalRole,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'principalRole':
          ?pulumi.Input.mapOptionalInputValue<
            GetEntitlementsFilterPrincipalRole,
            Map<String, dynamic>
          >(principalRole, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      principalRole: pulumi.decodeOptionalObjectInput(
        map['principalRole'],
        GetEntitlementsFilterPrincipalRole.fromMap,
      ),
    );
  }
}
