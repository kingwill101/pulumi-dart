// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource.dart';

/// {@template pulumi_dnsresolver_dns_resolver_args_doc}
/// The set of arguments for DnsResolver.
/// {@endtemplate}
/// {@macro pulumi_dnsresolver_dns_resolver_args_doc}
class const DnsResolverArgs({
  /// The name of the DNS resolver.
  final pulumi.Input<String?>? dnsResolverName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The reference to the virtual network. This cannot be changed after creation.
  required final pulumi.Input<SubResource> virtualNetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsResolverName': ?dnsResolverName,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'virtualNetwork':
          pulumi.Input.mapInputValue<SubResource, Map<String, dynamic>>(
            virtualNetwork,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsResolverName: pulumi.decodeOptionalInput(
        map['dnsResolverName'],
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
      virtualNetwork: pulumi.decodeObjectInput(
        map['virtualNetwork'],
        SubResource.fromMap,
      ),
    );
  }
}
