// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_open_zfs_snapshot_filter.dart';

/// {@template pulumi_fsx_get_open_zfs_snapshot_get_open_zfs_snapshot_args_doc}
/// Arguments for getOpenZfsSnapshot.
/// {@endtemplate}
/// {@macro pulumi_fsx_get_open_zfs_snapshot_get_open_zfs_snapshot_args_doc}
class const GetOpenZfsSnapshotArgs({
  /// Configuration block. Detailed below.
  final pulumi.Input<List<GetOpenZfsSnapshotFilter>?>? filters,

  /// If more than one result is returned, use the most recent snapshot.
  final pulumi.Input<bool?>? mostRecent,

  /// Name of the snapshot.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Returns information on a specific snapshot_id.
  final pulumi.Input<List<String>?>? snapshotIds,

  /// List of Tag values, with a maximum of 50 elements.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetOpenZfsSnapshotFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetOpenZfsSnapshotFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'mostRecent': ?mostRecent,
      'name': ?name,
      'region': ?region,
      'snapshotIds': ?snapshotIds,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetOpenZfsSnapshotFilter.fromMap),
      ),
      mostRecent: pulumi.decodeOptionalInput(
        map['mostRecent'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      snapshotIds: pulumi.decodeOptionalInput(
        map['snapshotIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
