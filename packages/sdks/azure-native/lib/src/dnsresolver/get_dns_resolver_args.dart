// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dnsresolver_get_dns_resolver_args_doc}
/// Arguments for getDnsResolver.
/// {@endtemplate}
/// {@macro pulumi_dnsresolver_get_dns_resolver_args_doc}
class const GetDnsResolverArgs({
  /// The name of the DNS resolver.
  required final pulumi.Input<String> dnsResolverName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsResolverName': dnsResolverName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsResolverName: pulumi.decodeInput(
        map['dnsResolverName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
