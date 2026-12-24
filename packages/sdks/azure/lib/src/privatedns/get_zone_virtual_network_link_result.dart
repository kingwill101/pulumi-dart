// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getZoneVirtualNetworkLink.
class const GetZoneVirtualNetworkLinkResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final String? privateDnsZoneName,

  /// Whether the auto-registration of virtual machine records in the virtual network in the Private DNS zone is enabled or not.
  final bool? registrationEnabled,

  /// The resolution policy of the Private DNS Zone Virtual Network Link.
  final String? resolutionPolicy,
  final String? resourceGroupName,

  /// A mapping of tags to assign to the resource.
  final Map<String, String>? tags,

  /// The ID of the Virtual Network that is linked to the DNS Zone.
  final String? virtualNetworkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': ?name,
      'privateDnsZoneName': ?privateDnsZoneName,
      'registrationEnabled': ?registrationEnabled,
      'resolutionPolicy': ?resolutionPolicy,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
      'virtualNetworkId': ?virtualNetworkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      privateDnsZoneName: pulumi.decodeOptional(
        map['privateDnsZoneName'],
        pulumi.decodeString,
      ),
      registrationEnabled: pulumi.decodeOptional(
        map['registrationEnabled'],
        pulumi.decodeBool,
      ),
      resolutionPolicy: pulumi.decodeOptional(
        map['resolutionPolicy'],
        pulumi.decodeString,
      ),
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
