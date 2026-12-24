// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getServiceTags.
class const GetServiceTagsResult({
  /// List of address prefixes for the service type (and optionally a specific region).
  final List<String>? addressPrefixes,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// List of IPv4 addresses for the service type (and optionally a specific region)
  final List<String>? ipv4Cidrs,

  /// List of IPv6 addresses for the service type (and optionally a specific region)
  final List<String>? ipv6Cidrs,
  final String? location,
  final String? locationFilter,

  /// The name of this Service Tags block.
  final String? name,
  final String? service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPrefixes': ?addressPrefixes,
      'id': ?id,
      'ipv4Cidrs': ?ipv4Cidrs,
      'ipv6Cidrs': ?ipv6Cidrs,
      'location': ?location,
      'locationFilter': ?locationFilter,
      'name': ?name,
      'service': ?service,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPrefixes: pulumi.decodeOptional(
        map['addressPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipv4Cidrs: pulumi.decodeOptional(
        map['ipv4Cidrs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipv6Cidrs: pulumi.decodeOptional(
        map['ipv6Cidrs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      locationFilter: pulumi.decodeOptional(
        map['locationFilter'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      service: pulumi.decodeOptional(map['service'], pulumi.decodeString),
    );
  }
}
