// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dnsresolver_get_dns_resolver_policy_args_doc}
/// Arguments for getDnsResolverPolicy.
/// {@endtemplate}
/// {@macro pulumi_dnsresolver_get_dns_resolver_policy_args_doc}
class const GetDnsResolverPolicyArgs({
  /// The name of the DNS resolver policy.
  required final pulumi.Input<String> dnsResolverPolicyName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsResolverPolicyName': dnsResolverPolicyName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsResolverPolicyName: pulumi.decodeInput(
        map['dnsResolverPolicyName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
