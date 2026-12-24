// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'organization_access_grant_principal_principal_attribute.dart';

class const OrganizationAccessGrantPrincipal({
  /// Attribute condition for attribute-based access. When set, the grant targets any principal matching all conditions. Supported only when `principalType` is `IDC_USER`. Up to 10 blocks. See below.
  final pulumi.Input<List<OrganizationAccessGrantPrincipalPrincipalAttribute>?>?
  principalAttributes,

  /// ID of the principal, such as an IAM role ARN or an Identity Center user or group ID. Must be 1-2048 characters and start with a letter or number.
  final pulumi.Input<String?>? principalId,

  /// Type of principal. Valid values are `IDC_USER`, `IDC_GROUP`, `IAM_USER`, `IAM_ROLE` and `IAM_ROOT`.
  required final pulumi.Input<String> principalType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'principalAttributes':
          ?pulumi.Input.mapOptionalInputValue<
            List<OrganizationAccessGrantPrincipalPrincipalAttribute>,
            List<Map<String, dynamic>>
          >(
            principalAttributes,
            (value) =>
                pulumi.Input.encodeList<
                  OrganizationAccessGrantPrincipalPrincipalAttribute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'principalId': ?principalId,
      'principalType': principalType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      principalAttributes: pulumi.decodeOptionalInput(
        map['principalAttributes'],
        (value) => pulumi.decodeObjectList(
          value,
          OrganizationAccessGrantPrincipalPrincipalAttribute.fromMap,
        ),
      ),
      principalId: pulumi.decodeOptionalInput(
        map['principalId'],
        pulumi.decodeString,
      ),
      principalType: pulumi.decodeInput(
        map['principalType'],
        pulumi.decodeString,
      ),
    );
  }
}
