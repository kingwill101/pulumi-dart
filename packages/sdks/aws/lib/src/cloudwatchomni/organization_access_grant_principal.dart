// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'organization_access_grant_principal_principal_attribute.dart';

class OrganizationAccessGrantPrincipal {
  /// Attribute condition for attribute-based access. When set, the grant targets any principal matching all conditions. Supported only when `principalType` is `IDC_USER`. Up to 10 blocks. See below.
  final pulumi.Input<List<OrganizationAccessGrantPrincipalPrincipalAttribute>?>? principalAttributes;
  /// ID of the principal, such as an IAM role ARN or an Identity Center user or group ID. Must be 1-2048 characters and start with a letter or number.
  final pulumi.Input<String?>? principalId;
  /// Type of principal. Valid values are `IDC_USER`, `IDC_GROUP`, `IAM_USER`, `IAM_ROLE` and `IAM_ROOT`.
  final pulumi.Input<String> principalType;

  /// Creates a new [OrganizationAccessGrantPrincipal].
  /// [principalAttributes] Attribute condition for attribute-based access. When set, the grant targets any principal matching all conditions. Supported only when `principalType` is `IDC_USER`. Up to 10 blocks. See below.
  /// [principalId] ID of the principal, such as an IAM role ARN or an Identity Center user or group ID. Must be 1-2048 characters and start with a letter or number.
  /// [principalType] Type of principal. Valid values are `IDC_USER`, `IDC_GROUP`, `IAM_USER`, `IAM_ROLE` and `IAM_ROOT`.
  const OrganizationAccessGrantPrincipal({
    this.principalAttributes,
    this.principalId,
    required this.principalType,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'principalAttributes': ?pulumi.Input.mapOptionalInputValue<List<OrganizationAccessGrantPrincipalPrincipalAttribute>, List<Map<String, dynamic>>>(principalAttributes, (value) => pulumi.Input.encodeList<OrganizationAccessGrantPrincipalPrincipalAttribute, Map<String, dynamic>>(value, (value) => value.toMap())),
      'principalId': ?principalId,
      'principalType': principalType,
    };
  }

  factory OrganizationAccessGrantPrincipal.fromMap(Map<String, dynamic> map) {
    return OrganizationAccessGrantPrincipal(
      principalAttributes: (() { final guardedValue = map['principalAttributes']; if (guardedValue == null) return null; return pulumi.Input.fromValue(pulumi.Input.decodeList<OrganizationAccessGrantPrincipalPrincipalAttribute>(guardedValue, (value) => OrganizationAccessGrantPrincipalPrincipalAttribute.fromMap((value as Map).cast<String, dynamic>()))); })(),
      principalId: (() { final guardedValue = map['principalId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      principalType: pulumi.Input.fromValue(map['principalType'] as String),
    );
  }
}
