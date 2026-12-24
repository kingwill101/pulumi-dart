// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_skus.dart';

/// Result data returned by get.
class const GetResult({
  /// The base size of the Elastic SAN resource in TiB.
  final int? baseSizeInTib,

  /// The base size of the Elastic SAN resource in TiB.
  final int? extendedSizeInTib,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Azure Region where the Elastic SAN exists.
  final String? location,

  /// The SKU name.
  final String? name,
  final String? resourceGroupName,

  /// A `sku` block as defined below.
  final List<GetSkus>? skus,

  /// A mapping of tags assigned to the Elastic SAN.
  final Map<String, String>? tags,

  /// Total Provisioned IOps of the Elastic SAN resource.
  final int? totalIops,

  /// Total Provisioned MBps Elastic SAN resource.
  final int? totalMbps,

  /// Total size of the Elastic SAN resource in TB.
  final int? totalSizeInTib,

  /// Total size of the provisioned Volumes in GiB.
  final int? totalVolumeSizeInGib,

  /// Total number of volume groups in this Elastic SAN resource.
  final int? volumeGroupCount,

  /// Logical zone for the Elastic SAN resource.
  final List<String>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseSizeInTib': ?baseSizeInTib,
      'extendedSizeInTib': ?extendedSizeInTib,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'skus': ?switch (skus) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetSkus, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'tags': ?tags,
      'totalIops': ?totalIops,
      'totalMbps': ?totalMbps,
      'totalSizeInTib': ?totalSizeInTib,
      'totalVolumeSizeInGib': ?totalVolumeSizeInGib,
      'volumeGroupCount': ?volumeGroupCount,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseSizeInTib: pulumi.decodeOptional(
        map['baseSizeInTib'],
        pulumi.decodeInt,
      ),
      extendedSizeInTib: pulumi.decodeOptional(
        map['extendedSizeInTib'],
        pulumi.decodeInt,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      skus: pulumi.decodeOptional(
        map['skus'],
        (value) => pulumi.decodeObjectList(value, GetSkus.fromMap),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      totalIops: pulumi.decodeOptional(map['totalIops'], pulumi.decodeInt),
      totalMbps: pulumi.decodeOptional(map['totalMbps'], pulumi.decodeInt),
      totalSizeInTib: pulumi.decodeOptional(
        map['totalSizeInTib'],
        pulumi.decodeInt,
      ),
      totalVolumeSizeInGib: pulumi.decodeOptional(
        map['totalVolumeSizeInGib'],
        pulumi.decodeInt,
      ),
      volumeGroupCount: pulumi.decodeOptional(
        map['volumeGroupCount'],
        pulumi.decodeInt,
      ),
      zones: pulumi.decodeOptional(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
