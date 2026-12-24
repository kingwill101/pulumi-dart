// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDedicatedHostGroup.
class const GetDedicatedHostGroupResult({
  /// Whether virtual machines or virtual machine scale sets be placed automatically on this Dedicated Host Group.
  final bool? automaticPlacementEnabled,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Azure location where the Dedicated Host Group exists.
  final String? location,
  final String? name,

  /// The number of fault domains that the Dedicated Host Group spans.
  final int? platformFaultDomainCount,
  final String? resourceGroupName,

  /// A mapping of tags assigned to the resource.
  final Map<String, String>? tags,

  /// A list of Availability Zones in which this Dedicated Host Group is located.
  final List<String>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automaticPlacementEnabled': ?automaticPlacementEnabled,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'platformFaultDomainCount': ?platformFaultDomainCount,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automaticPlacementEnabled: pulumi.decodeOptional(
        map['automaticPlacementEnabled'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      platformFaultDomainCount: pulumi.decodeOptional(
        map['platformFaultDomainCount'],
        pulumi.decodeInt,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      zones: pulumi.decodeOptional(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
