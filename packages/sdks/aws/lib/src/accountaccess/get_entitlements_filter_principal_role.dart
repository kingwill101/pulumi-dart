// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_entitlements_filter_principal_role_principal.dart';

class const GetEntitlementsFilterPrincipalRole({
  /// AWS account ID to filter entitlements by.
  final pulumi.Input<String?>? accountId,

  /// principal to filter entitlements by. See `filter.principal_role.principal` Block below.
  final pulumi.Input<GetEntitlementsFilterPrincipalRolePrincipal?>? principal,

  /// IAM role ARN to filter entitlements by.
  final pulumi.Input<String?>? roleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'principal':
          ?pulumi.Input.mapOptionalInputValue<
            GetEntitlementsFilterPrincipalRolePrincipal,
            Map<String, dynamic>
          >(principal, (value) => value.toMap()),
      'roleArn': ?roleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      principal: pulumi.decodeOptionalObjectInput(
        map['principal'],
        GetEntitlementsFilterPrincipalRolePrincipal.fromMap,
      ),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
    );
  }
}
