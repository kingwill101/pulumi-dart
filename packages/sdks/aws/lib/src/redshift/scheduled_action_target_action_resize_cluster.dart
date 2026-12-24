// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScheduledActionTargetActionResizeCluster({
  /// A boolean value indicating whether the resize operation is using the classic resize process. Default: `false`.
  final pulumi.Input<bool?>? classic,

  /// The unique identifier for the cluster to resize.
  required final pulumi.Input<String> clusterIdentifier,

  /// The new cluster type for the specified cluster.
  final pulumi.Input<String?>? clusterType,

  /// The new node type for the nodes you are adding.
  final pulumi.Input<String?>? nodeType,

  /// The new number of nodes for the cluster.
  final pulumi.Input<int?>? numberOfNodes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'classic': ?classic,
      'clusterIdentifier': clusterIdentifier,
      'clusterType': ?clusterType,
      'nodeType': ?nodeType,
      'numberOfNodes': ?numberOfNodes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      classic: pulumi.decodeOptionalInput(map['classic'], pulumi.decodeBool),
      clusterIdentifier: pulumi.decodeInput(
        map['clusterIdentifier'],
        pulumi.decodeString,
      ),
      clusterType: pulumi.decodeOptionalInput(
        map['clusterType'],
        pulumi.decodeString,
      ),
      nodeType: pulumi.decodeOptionalInput(
        map['nodeType'],
        pulumi.decodeString,
      ),
      numberOfNodes: pulumi.decodeOptionalInput(
        map['numberOfNodes'],
        pulumi.decodeInt,
      ),
    );
  }
}
