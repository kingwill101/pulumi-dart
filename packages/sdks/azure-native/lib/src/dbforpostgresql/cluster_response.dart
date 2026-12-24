// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Cluster properties of a server.
class ClusterResponse {
  /// Number of nodes assigned to the elastic cluster.
  final pulumi.Input<int?>? clusterSize;

  /// Default database name for the elastic cluster.
  final pulumi.Input<String?>? defaultDatabaseName;

  /// Creates a new [ClusterResponse].
  /// [clusterSize] Number of nodes assigned to the elastic cluster.
  /// [defaultDatabaseName] Default database name for the elastic cluster.
  new({pulumi.Input<int?>? clusterSize, this.defaultDatabaseName})
    : clusterSize = clusterSize ?? pulumi.Input.fromValue(0);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterSize': ?clusterSize,
      'defaultDatabaseName': ?defaultDatabaseName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterSize: pulumi.decodeOptionalInput(
        map['clusterSize'],
        pulumi.decodeInt,
      ),
      defaultDatabaseName: pulumi.decodeOptionalInput(
        map['defaultDatabaseName'],
        pulumi.decodeString,
      ),
    );
  }
}
