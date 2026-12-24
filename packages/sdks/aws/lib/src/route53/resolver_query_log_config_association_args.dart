// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_route53_resolver_query_log_config_association_resolver_query_log_config_association_args_doc}
/// The set of arguments for ResolverQueryLogConfigAssociation.
/// {@endtemplate}
/// {@macro pulumi_route53_resolver_query_log_config_association_resolver_query_log_config_association_args_doc}
class const ResolverQueryLogConfigAssociationArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The ID of the Route 53 Resolver query logging configuration that you want to associate a VPC with.
  required final pulumi.Input<String> resolverQueryLogConfigId,

  /// The ID of a VPC that you want this query logging configuration to log queries for.
  required final pulumi.Input<String> resourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'resolverQueryLogConfigId': resolverQueryLogConfigId,
      'resourceId': resourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resolverQueryLogConfigId: pulumi.decodeInput(
        map['resolverQueryLogConfigId'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
    );
  }
}
