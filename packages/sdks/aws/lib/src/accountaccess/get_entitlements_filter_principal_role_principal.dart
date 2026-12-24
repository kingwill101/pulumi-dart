// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_entitlements_filter_principal_role_principal_identity_center.dart';

class const GetEntitlementsFilterPrincipalRolePrincipal({
  /// IAM Identity Center principal filter criteria. See `filter.principal_role.principal.identity_center` Block below.
  final pulumi.Input<
    GetEntitlementsFilterPrincipalRolePrincipalIdentityCenter?
  >?
  identityCenter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityCenter':
          ?pulumi.Input.mapOptionalInputValue<
            GetEntitlementsFilterPrincipalRolePrincipalIdentityCenter,
            Map<String, dynamic>
          >(identityCenter, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityCenter: pulumi.decodeOptionalObjectInput(
        map['identityCenter'],
        GetEntitlementsFilterPrincipalRolePrincipalIdentityCenter.fromMap,
      ),
    );
  }
}
