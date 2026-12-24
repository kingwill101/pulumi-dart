// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_rds_get_cluster_snapshot_get_cluster_snapshot_args_doc}
/// Arguments for getClusterSnapshot.
/// {@endtemplate}
/// {@macro pulumi_rds_get_cluster_snapshot_get_cluster_snapshot_args_doc}
class const GetClusterSnapshotArgs({
  /// Returns the list of snapshots created by the specific db_cluster
  final pulumi.Input<String?>? dbClusterIdentifier,

  /// Returns information on a specific snapshot_id.
  final pulumi.Input<String?>? dbClusterSnapshotIdentifier,

  /// Set this value to true to include manual DB Cluster Snapshots that are public and can be copied or restored by any AWS account, otherwise set this value to false. The default is `false`.
  final pulumi.Input<bool?>? includePublic,

  /// Set this value to true to include shared manual DB Cluster Snapshots from other AWS accounts that this AWS account has been given permission to copy or restore, otherwise set this value to false. The default is `false`.
  final pulumi.Input<bool?>? includeShared,

  /// If more than one result is returned, use the most recent Snapshot.
  final pulumi.Input<bool?>? mostRecent,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Type of snapshots to be returned. If you don't specify a SnapshotType value, then both automated and manual DB cluster snapshots are returned. Shared and public DB Cluster Snapshots are not included in the returned results by default. Possible values are, `automated`, `manual`, `shared`, `public` and `awsbackup`.
  final pulumi.Input<String?>? snapshotType,

  /// Mapping of tags, each pair of which must exactly match a pair on the desired DB cluster snapshot.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dbClusterIdentifier': ?dbClusterIdentifier,
      'dbClusterSnapshotIdentifier': ?dbClusterSnapshotIdentifier,
      'includePublic': ?includePublic,
      'includeShared': ?includeShared,
      'mostRecent': ?mostRecent,
      'region': ?region,
      'snapshotType': ?snapshotType,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dbClusterIdentifier: pulumi.decodeOptionalInput(
        map['dbClusterIdentifier'],
        pulumi.decodeString,
      ),
      dbClusterSnapshotIdentifier: pulumi.decodeOptionalInput(
        map['dbClusterSnapshotIdentifier'],
        pulumi.decodeString,
      ),
      includePublic: pulumi.decodeOptionalInput(
        map['includePublic'],
        pulumi.decodeBool,
      ),
      includeShared: pulumi.decodeOptionalInput(
        map['includeShared'],
        pulumi.decodeBool,
      ),
      mostRecent: pulumi.decodeOptionalInput(
        map['mostRecent'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      snapshotType: pulumi.decodeOptionalInput(
        map['snapshotType'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
