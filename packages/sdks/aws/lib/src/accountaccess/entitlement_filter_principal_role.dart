// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'entitlement_filter_principal_role_principal.dart';

class const EntitlementFilterPrincipalRole({
  final pulumi.Input<String?>? accountId,

  /// Principal configuration. See `entitlement.principal_role.principal` Block below.
  final pulumi.Input<EntitlementFilterPrincipalRolePrincipal?>? principal,

  /// ARN of the IAM role in the target AWS account that the principal is granted access to.
  final pulumi.Input<String?>? roleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'principal':
          ?pulumi.Input.mapOptionalInputValue<
            EntitlementFilterPrincipalRolePrincipal,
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
        EntitlementFilterPrincipalRolePrincipal.fromMap,
      ),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
    );
  }
}
