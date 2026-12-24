// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sesv2_tenant_tenant_args_doc}
/// The set of arguments for Tenant.
/// {@endtemplate}
/// {@macro pulumi_sesv2_tenant_tenant_args_doc}
class const TenantArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the tenant.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Name of the SESV2 tenant.  The name must be unique within the AWS account and Region.  Changing the tenant name forces creation of a new tenant.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> tenantName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'tags': ?tags,
      'tenantName': tenantName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenantName: pulumi.decodeInput(map['tenantName'], pulumi.decodeString),
    );
  }
}
