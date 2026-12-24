// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dnsresolver_dns_resolver_policy_args_doc}
/// The set of arguments for DnsResolverPolicy.
/// {@endtemplate}
/// {@macro pulumi_dnsresolver_dns_resolver_policy_args_doc}
class const DnsResolverPolicyArgs({
  /// The name of the DNS resolver policy.
  final pulumi.Input<String?>? dnsResolverPolicyName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsResolverPolicyName': ?dnsResolverPolicyName,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsResolverPolicyName: pulumi.decodeOptionalInput(
        map['dnsResolverPolicyName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
