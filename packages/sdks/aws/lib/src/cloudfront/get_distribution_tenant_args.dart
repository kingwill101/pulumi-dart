// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudfront_get_distribution_tenant_get_distribution_tenant_args_doc}
/// Arguments for getDistributionTenant.
/// {@endtemplate}
/// {@macro pulumi_cloudfront_get_distribution_tenant_get_distribution_tenant_args_doc}
class const GetDistributionTenantArgs({
  /// ARN for the distribution tenant.
  final pulumi.Input<String?>? arn,

  /// An associated domain of the distribution tenant. Exactly one of `id` or `domain` must be specified.
  final pulumi.Input<String?>? domain,

  /// Identifier for the distribution tenant. For example: `EDFDVBD632BHDS5`. Exactly one of `id` or `domain` must be specified.
  final pulumi.Input<String?>? id,
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'domain': ?domain,
      'id': ?id,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
