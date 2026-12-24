// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getZone.
class const GetZoneResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Maximum number of Records in the zone.
  final int? maxNumberOfRecordSets,
  final String? name,

  /// A list of values that make up the NS record for the zone.
  final List<String>? nameServers,

  /// The number of records already in the zone.
  final int? numberOfRecordSets,
  final String? resourceGroupName,

  /// A mapping of tags assigned to the DNS Zone.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'maxNumberOfRecordSets': ?maxNumberOfRecordSets,
      'name': ?name,
      'nameServers': ?nameServers,
      'numberOfRecordSets': ?numberOfRecordSets,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      maxNumberOfRecordSets: pulumi.decodeOptional(
        map['maxNumberOfRecordSets'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nameServers: pulumi.decodeOptional(
        map['nameServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      numberOfRecordSets: pulumi.decodeOptional(
        map['numberOfRecordSets'],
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
    );
  }
}
