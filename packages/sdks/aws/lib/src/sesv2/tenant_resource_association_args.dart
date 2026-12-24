// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sesv2_tenant_resource_association_tenant_resource_association_args_doc}
/// The set of arguments for TenantResourceAssociation.
/// {@endtemplate}
/// {@macro pulumi_sesv2_tenant_resource_association_tenant_resource_association_args_doc}
class const TenantResourceAssociationArgs({
  /// AWS region for SESv2 operations. If not specified, the default provider region is used.
  final pulumi.Input<String?>? region,

  /// ARN of the SES resource to associate with the tenant.
  required final pulumi.Input<String> resourceArn,

  /// Name of SES Tenant.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> tenantName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'resourceArn': resourceArn,
      'tenantName': tenantName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceArn: pulumi.decodeInput(map['resourceArn'], pulumi.decodeString),
      tenantName: pulumi.decodeInput(map['tenantName'], pulumi.decodeString),
    );
  }
}
