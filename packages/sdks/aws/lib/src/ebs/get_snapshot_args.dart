// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_snapshot_filter.dart';

/// {@template pulumi_ebs_get_snapshot_get_snapshot_args_doc}
/// Arguments for getSnapshot.
/// {@endtemplate}
/// {@macro pulumi_ebs_get_snapshot_get_snapshot_args_doc}
class const GetSnapshotArgs({
  /// One or more name/value pairs to filter off of. There are several valid keys, for a full reference, check out [describe-snapshots in the AWS CLI reference](http://docs.aws.amazon.com/cli/latest/reference/ec2/describe-snapshots.html).
  final pulumi.Input<List<GetSnapshotFilter>?>? filters,

  /// If more than one result is returned, use the most recent snapshot.
  final pulumi.Input<bool?>? mostRecent,

  /// Returns the snapshots owned by the specified owner ID. Multiple owners can be specified.
  final pulumi.Input<List<String>?>? owners,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// One or more AWS accounts IDs that can create volumes from the snapshot.
  final pulumi.Input<List<String>?>? restorableByUserIds,

  /// Returns information on a specific snapshot_id.
  final pulumi.Input<List<String>?>? snapshotIds,

  /// Map of tags for the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetSnapshotFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetSnapshotFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'mostRecent': ?mostRecent,
      'owners': ?owners,
      'region': ?region,
      'restorableByUserIds': ?restorableByUserIds,
      'snapshotIds': ?snapshotIds,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetSnapshotFilter.fromMap),
      ),
      mostRecent: pulumi.decodeOptionalInput(
        map['mostRecent'],
        pulumi.decodeBool,
      ),
      owners: pulumi.decodeOptionalInput(
        map['owners'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      restorableByUserIds: pulumi.decodeOptionalInput(
        map['restorableByUserIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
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
