// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_entitlements_entitlement_entitlement_principal_role_principal.dart';

class const GetEntitlementsEntitlementEntitlementPrincipalRole({
  /// 12-digit AWS account ID for the target role.
  required final pulumi.Input<String> accountId,

  /// Human-readable name of the target account.
  required final pulumi.Input<String> accountName,

  /// IAM Identity Center principal granted access. See `entitlements.entitlement.principal_role.principal` Block below.
  required final pulumi.Input<
    List<GetEntitlementsEntitlementEntitlementPrincipalRolePrincipal>
  >
  principals,

  /// Target IAM role ARN.
  required final pulumi.Input<String> roleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'accountName': accountName,
      'principals':
          pulumi.Input.mapInputValue<
            List<GetEntitlementsEntitlementEntitlementPrincipalRolePrincipal>,
            List<Map<String, dynamic>>
          >(
            principals,
            (value) =>
                pulumi.Input.encodeList<
                  GetEntitlementsEntitlementEntitlementPrincipalRolePrincipal,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'roleArn': roleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      principals: pulumi.decodeInput(
        map['principals'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEntitlementsEntitlementEntitlementPrincipalRolePrincipal.fromMap,
        ),
      ),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
    );
  }
}
