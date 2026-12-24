// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getResolver.
class const GetResolverResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Azure Region where the Private DNS Resolver exists.
  final String? location,
  final String? name,
  final String? resourceGroupName,

  /// The tags assigned to the Private DNS Resolver.
  final Map<String, String>? tags,

  /// The ID of the Virtual Network that is linked to the Private DNS Resolver.
  final String? virtualNetworkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
      'virtualNetworkId': ?virtualNetworkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualNetworkId: pulumi.decodeOptional(
        map['virtualNetworkId'],
        pulumi.decodeString,
      ),
    );
  }
}
