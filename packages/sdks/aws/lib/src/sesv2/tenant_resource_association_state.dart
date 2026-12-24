// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering TenantResourceAssociation resources.
class const TenantResourceAssociationState({
  /// AWS region for SESv2 operations. If not specified, the default provider region is used.
  final pulumi.Input<String?>? region,

  /// ARN of the SES resource to associate with the tenant.
  final pulumi.Input<String?>? resourceArn,

  /// Name of SES Tenant.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? tenantName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'resourceArn': ?resourceArn,
      'tenantName': ?tenantName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceArn: pulumi.decodeOptionalInput(
        map['resourceArn'],
        pulumi.decodeString,
      ),
      tenantName: pulumi.decodeOptionalInput(
        map['tenantName'],
        pulumi.decodeString,
      ),
    );
  }
}
