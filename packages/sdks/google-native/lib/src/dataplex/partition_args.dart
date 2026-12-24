// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dataplex_v1_partition_args_doc}
/// The set of arguments for Partition.
/// {@endtemplate}
/// {@macro pulumi_dataplex_v1_partition_args_doc}
class const PartitionArgs({
  required final pulumi.Input<String> entityId,

  /// Optional. The etag for this partition.
  final pulumi.Input<String?>? etag,
  required final pulumi.Input<String> lakeId,

  /// Immutable. The location of the entity data within the partition, for example, gs://bucket/path/to/entity/key1=value1/key2=value2. Or projects//datasets//tables/
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? project,

  /// Immutable. The set of values representing the partition, which correspond to the partition schema defined in the parent entity.
  required final pulumi.Input<List<String>> values,
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entityId': entityId,
      'etag': ?etag,
      'lakeId': lakeId,
      'location': ?location,
      'project': ?project,
      'values': values,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entityId: pulumi.decodeInput(map['entityId'], pulumi.decodeString),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      lakeId: pulumi.decodeInput(map['lakeId'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      values: pulumi.decodeInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
