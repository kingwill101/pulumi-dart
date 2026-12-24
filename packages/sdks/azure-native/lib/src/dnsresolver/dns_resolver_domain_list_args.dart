// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dnsresolver_dns_resolver_domain_list_args_doc}
/// The set of arguments for DnsResolverDomainList.
/// {@endtemplate}
/// {@macro pulumi_dnsresolver_dns_resolver_domain_list_args_doc}
class const DnsResolverDomainListArgs({
  /// The name of the DNS resolver domain list.
  final pulumi.Input<String?>? dnsResolverDomainListName,

  /// The domains in the domain list.
  required final pulumi.Input<List<String>> domains,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsResolverDomainListName': ?dnsResolverDomainListName,
      'domains': domains,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsResolverDomainListName: pulumi.decodeOptionalInput(
        map['dnsResolverDomainListName'],
        pulumi.decodeString,
      ),
      domains: pulumi.decodeInput(
        map['domains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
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
