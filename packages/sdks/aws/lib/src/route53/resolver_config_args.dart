// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_route53_resolver_config_resolver_config_args_doc}
/// The set of arguments for ResolverConfig.
/// {@endtemplate}
/// {@macro pulumi_route53_resolver_config_resolver_config_args_doc}
class const ResolverConfigArgs({
  /// Indicates whether or not the Resolver will create autodefined rules for reverse DNS lookups. Valid values: `ENABLE`, `DISABLE`.
  required final pulumi.Input<String> autodefinedReverseFlag,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The ID of the VPC that the configuration is for.
  required final pulumi.Input<String> resourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autodefinedReverseFlag': autodefinedReverseFlag,
      'region': ?region,
      'resourceId': resourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autodefinedReverseFlag: pulumi.decodeInput(
        map['autodefinedReverseFlag'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
    );
  }
}
