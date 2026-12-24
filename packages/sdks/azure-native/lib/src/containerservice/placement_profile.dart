// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'placement_v1_cluster_resource_placement_spec.dart';

/// The configuration profile for default ClusterResourcePlacement for placement.
class const PlacementProfile({
  /// The default ClusterResourcePlacement policy configuration.
  final pulumi.Input<PlacementV1ClusterResourcePlacementSpec?>?
  defaultClusterResourcePlacement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultClusterResourcePlacement':
          ?pulumi.Input.mapOptionalInputValue<
            PlacementV1ClusterResourcePlacementSpec,
            Map<String, dynamic>
          >(defaultClusterResourcePlacement, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultClusterResourcePlacement: pulumi.decodeOptionalObjectInput(
        map['defaultClusterResourcePlacement'],
        PlacementV1ClusterResourcePlacementSpec.fromMap,
      ),
    );
  }
}
