// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'placement_v1_cluster_affinity.dart';

/// Affinity is a group of cluster affinity scheduling rules. More to be added.
class const PlacementV1Affinity({
  /// ClusterAffinity contains cluster affinity scheduling rules for the selected resources.
  final pulumi.Input<PlacementV1ClusterAffinity?>? clusterAffinity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterAffinity':
          ?pulumi.Input.mapOptionalInputValue<
            PlacementV1ClusterAffinity,
            Map<String, dynamic>
          >(clusterAffinity, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterAffinity: pulumi.decodeOptionalObjectInput(
        map['clusterAffinity'],
        PlacementV1ClusterAffinity.fromMap,
      ),
    );
  }
}
