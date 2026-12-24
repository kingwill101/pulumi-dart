// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_group_identity.dart';

/// Result data returned by getGroup.
class const GetGroupResult({
  /// The FQDN of the Container Group instance derived from `dnsNameLabel`.
  final String? fqdn,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A `identity` block as defined below.
  final List<GetGroupIdentity>? identities,

  /// The IP address allocated to the Container Group instance.
  final String? ipAddress,

  /// The Azure Region where the Container Group instance exists.
  final String? location,
  final String? name,
  final String? resourceGroupName,

  /// The subnet resource IDs for a container group.
  final List<String>? subnetIds,

  /// A mapping of tags assigned to the Container Group instance.
  final Map<String, String>? tags,

  /// A list of Availability Zones in which this Container Group is located.
  final List<String>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fqdn': ?fqdn,
      'id': ?id,
      'identities': ?switch (identities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetGroupIdentity, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'ipAddress': ?ipAddress,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'subnetIds': ?subnetIds,
      'tags': ?tags,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fqdn: pulumi.decodeOptional(map['fqdn'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identities: pulumi.decodeOptional(
        map['identities'],
        (value) => pulumi.decodeObjectList(value, GetGroupIdentity.fromMap),
      ),
      ipAddress: pulumi.decodeOptional(map['ipAddress'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      subnetIds: pulumi.decodeOptional(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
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
