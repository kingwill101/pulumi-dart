// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAvailabilitySet.
class const GetAvailabilitySetResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The supported Azure location where the Availability Set exists.
  final String? location,

  /// Whether the availability set is managed or not.
  final bool? managed,
  final String? name,

  /// The number of fault domains that are used.
  final String? platformFaultDomainCount,

  /// The number of update domains that are used.
  final String? platformUpdateDomainCount,
  final String? resourceGroupName,

  /// A mapping of tags assigned to the resource.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'location': ?location,
      'managed': ?managed,
      'name': ?name,
      'platformFaultDomainCount': ?platformFaultDomainCount,
      'platformUpdateDomainCount': ?platformUpdateDomainCount,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managed: pulumi.decodeOptional(map['managed'], pulumi.decodeBool),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      platformFaultDomainCount: pulumi.decodeOptional(
        map['platformFaultDomainCount'],
        pulumi.decodeString,
      ),
      platformUpdateDomainCount: pulumi.decodeOptional(
        map['platformUpdateDomainCount'],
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
    );
  }
}
