// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_resolver_inbound_endpoint_ip_configuration.dart';

/// Result data returned by getResolverInboundEndpoint.
class const GetResolverInboundEndpointResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A list of `ipConfigurations` block as defined below.
  final List<GetResolverInboundEndpointIpConfiguration>? ipConfigurations,

  /// The Azure Region where the Private DNS Resolver Inbound Endpoint exists.
  final String? location,
  final String? name,
  final String? privateDnsResolverId,

  /// The tags assigned to the Private DNS Resolver Inbound Endpoint.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'ipConfigurations': ?switch (ipConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetResolverInboundEndpointIpConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'location': ?location,
      'name': ?name,
      'privateDnsResolverId': ?privateDnsResolverId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipConfigurations: pulumi.decodeOptional(
        map['ipConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetResolverInboundEndpointIpConfiguration.fromMap,
        ),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      privateDnsResolverId: pulumi.decodeOptional(
        map['privateDnsResolverId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
