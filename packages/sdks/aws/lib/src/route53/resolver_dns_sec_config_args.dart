// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_route53_resolver_dns_sec_config_resolver_dns_sec_config_args_doc}
/// The set of arguments for ResolverDnsSecConfig.
/// {@endtemplate}
/// {@macro pulumi_route53_resolver_dns_sec_config_resolver_dns_sec_config_args_doc}
class const ResolverDnsSecConfigArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the VPC that you're updating the DNSSEC validation status for.
  required final pulumi.Input<String> resourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'region': ?region, 'resourceId': resourceId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
    );
  }
}
