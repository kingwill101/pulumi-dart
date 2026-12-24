// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_snapshot_ids_filter.dart';

/// {@template pulumi_ebs_get_snapshot_ids_get_snapshot_ids_args_doc}
/// Arguments for getSnapshotIds.
/// {@endtemplate}
/// {@macro pulumi_ebs_get_snapshot_ids_get_snapshot_ids_args_doc}
class const GetSnapshotIdsArgs({
  /// One or more name/value pairs to filter off of. There are several valid keys, for a full reference, check out [describe-volumes in the AWS CLI reference](http://docs.aws.amazon.com/cli/latest/reference/ec2/describe-snapshots.html).
  final pulumi.Input<List<GetSnapshotIdsFilter>?>? filters,

  /// Returns the snapshots owned by the specified owner ID. Multiple owners can be specified.
  final pulumi.Input<List<String>?>? owners,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// One or more AWS accounts IDs that can create volumes from the snapshot.
  final pulumi.Input<List<String>?>? restorableByUserIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetSnapshotIdsFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetSnapshotIdsFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'owners': ?owners,
      'region': ?region,
      'restorableByUserIds': ?restorableByUserIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetSnapshotIdsFilter.fromMap),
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
    );
  }
}
