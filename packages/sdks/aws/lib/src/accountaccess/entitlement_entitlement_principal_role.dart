// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'entitlement_entitlement_principal_role_principal.dart';

class const EntitlementEntitlementPrincipalRole({
  /// Target AWS account ID.
  final pulumi.Input<String?>? accountId,

  /// Target AWS account name.
  final pulumi.Input<String?>? accountName,

  /// Principal configuration. See `entitlement.principal_role.principal` Block below.
  required final pulumi.Input<EntitlementEntitlementPrincipalRolePrincipal>
  principal,

  /// ARN of the IAM role in the target AWS account that the principal is granted access to.
  required final pulumi.Input<String> roleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'accountName': ?accountName,
      'principal':
          pulumi.Input.mapInputValue<
            EntitlementEntitlementPrincipalRolePrincipal,
            Map<String, dynamic>
          >(principal, (value) => value.toMap()),
      'roleArn': roleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      accountName: pulumi.decodeOptionalInput(
        map['accountName'],
        pulumi.decodeString,
      ),
      principal: pulumi.decodeObjectInput(
        map['principal'],
        EntitlementEntitlementPrincipalRolePrincipal.fromMap,
      ),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
    );
  }
}
