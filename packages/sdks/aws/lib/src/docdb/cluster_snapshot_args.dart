// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_docdb_cluster_snapshot_cluster_snapshot_args_doc}
/// The set of arguments for ClusterSnapshot.
/// {@endtemplate}
/// {@macro pulumi_docdb_cluster_snapshot_cluster_snapshot_args_doc}
class const ClusterSnapshotArgs({
  /// The DocumentDB Cluster Identifier from which to take the snapshot.
  required final pulumi.Input<String> dbClusterIdentifier,

  /// The Identifier for the snapshot.
  required final pulumi.Input<String> dbClusterSnapshotIdentifier,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dbClusterIdentifier': dbClusterIdentifier,
      'dbClusterSnapshotIdentifier': dbClusterSnapshotIdentifier,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dbClusterIdentifier: pulumi.decodeInput(
        map['dbClusterIdentifier'],
        pulumi.decodeString,
      ),
      dbClusterSnapshotIdentifier: pulumi.decodeInput(
        map['dbClusterSnapshotIdentifier'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
