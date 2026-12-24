// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDnsZone.
class const GetDnsZoneResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Maximum number of recordsets that can be created in this Private Zone.
  final int? maxNumberOfRecordSets,

  /// Maximum number of Virtual Networks that can be linked to this Private Zone.
  final int? maxNumberOfVirtualNetworkLinks,

  /// Maximum number of Virtual Networks that can be linked to this Private Zone with registration enabled.
  final int? maxNumberOfVirtualNetworkLinksWithRegistration,
  final String? name,

  /// The number of recordsets currently in the zone.
  final int? numberOfRecordSets,
  final String? resourceGroupName,

  /// A mapping of tags for the zone.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'maxNumberOfRecordSets': ?maxNumberOfRecordSets,
      'maxNumberOfVirtualNetworkLinks': ?maxNumberOfVirtualNetworkLinks,
      'maxNumberOfVirtualNetworkLinksWithRegistration':
          ?maxNumberOfVirtualNetworkLinksWithRegistration,
      'name': ?name,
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
      maxNumberOfVirtualNetworkLinks: pulumi.decodeOptional(
        map['maxNumberOfVirtualNetworkLinks'],
        pulumi.decodeInt,
      ),
      maxNumberOfVirtualNetworkLinksWithRegistration: pulumi.decodeOptional(
        map['maxNumberOfVirtualNetworkLinksWithRegistration'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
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
