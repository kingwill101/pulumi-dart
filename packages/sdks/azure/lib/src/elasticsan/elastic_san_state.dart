// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'elastic_san_sku.dart';

/// Input properties used for looking up and filtering ElasticSan resources.
class const ElasticSanState({
  /// Specifies the base size of the Elastic SAN resource in TiB. Possible values are between `1` and `100`.
  ///
  /// &gt; **Note:** When updating `baseSizeInTib`, the new value should be greater than the existing one.
  final pulumi.Input<int?>? baseSizeInTib,

  /// Specifies the extended size of the Elastic SAN resource in TiB. Possible values are between `1` and `100`.
  ///
  /// &gt; **Note:** `extendedSizeInTib` cannot be removed and when updating, the new value should be greater than the existing one.
  final pulumi.Input<int?>? extendedSizeInTib,

  /// The Azure Region where the Elastic SAN resource should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name of this Elastic SAN resource. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the name of the Resource Group within which this Elastic SAN resource should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A `sku` block as defined below.
  final pulumi.Input<ElasticSanSku?>? sku,

  /// A mapping of tags which should be assigned to the Elastic SAN resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Total Provisioned IOps of the Elastic SAN resource.
  final pulumi.Input<int?>? totalIops,

  /// Total Provisioned MBps Elastic SAN resource.
  final pulumi.Input<int?>? totalMbps,

  /// Total size of the Elastic SAN resource in TB.
  final pulumi.Input<int?>? totalSizeInTib,

  /// Total size of the provisioned Volumes in GiB.
  final pulumi.Input<int?>? totalVolumeSizeInGib,

  /// Total number of volume groups in this Elastic SAN resource.
  final pulumi.Input<int?>? volumeGroupCount,

  /// Logical zone for the Elastic SAN resource. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** `zones` cannot be specified if `sku.name` is set to `Premium_ZRS`.
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseSizeInTib': ?baseSizeInTib,
      'extendedSizeInTib': ?extendedSizeInTib,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            ElasticSanSku,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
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
      baseSizeInTib: pulumi.decodeOptionalInput(
        map['baseSizeInTib'],
        pulumi.decodeInt,
      ),
      extendedSizeInTib: pulumi.decodeOptionalInput(
        map['extendedSizeInTib'],
        pulumi.decodeInt,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], ElasticSanSku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      totalIops: pulumi.decodeOptionalInput(map['totalIops'], pulumi.decodeInt),
      totalMbps: pulumi.decodeOptionalInput(map['totalMbps'], pulumi.decodeInt),
      totalSizeInTib: pulumi.decodeOptionalInput(
        map['totalSizeInTib'],
        pulumi.decodeInt,
      ),
      totalVolumeSizeInGib: pulumi.decodeOptionalInput(
        map['totalVolumeSizeInGib'],
        pulumi.decodeInt,
      ),
      volumeGroupCount: pulumi.decodeOptionalInput(
        map['volumeGroupCount'],
        pulumi.decodeInt,
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
