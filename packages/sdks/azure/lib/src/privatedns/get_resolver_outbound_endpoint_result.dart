// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getResolverOutboundEndpoint.
class const GetResolverOutboundEndpointResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Azure Region where the Private DNS Resolver Outbound Endpoint exists.
  final String? location,
  final String? name,
  final String? privateDnsResolverId,

  /// The ID of the Subnet that is linked to the Private DNS Resolver Outbound Endpoint.
  final String? subnetId,

  /// The tags assigned to the Private DNS Resolver Outbound Endpoint.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'privateDnsResolverId': ?privateDnsResolverId,
      'subnetId': ?subnetId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      privateDnsResolverId: pulumi.decodeOptional(
        map['privateDnsResolverId'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeOptional(map['subnetId'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
