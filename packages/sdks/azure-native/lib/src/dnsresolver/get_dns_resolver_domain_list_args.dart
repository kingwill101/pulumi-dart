// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dnsresolver_get_dns_resolver_domain_list_args_doc}
/// Arguments for getDnsResolverDomainList.
/// {@endtemplate}
/// {@macro pulumi_dnsresolver_get_dns_resolver_domain_list_args_doc}
class const GetDnsResolverDomainListArgs({
  /// The name of the DNS resolver domain list.
  required final pulumi.Input<String> dnsResolverDomainListName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsResolverDomainListName': dnsResolverDomainListName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsResolverDomainListName: pulumi.decodeInput(
        map['dnsResolverDomainListName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
