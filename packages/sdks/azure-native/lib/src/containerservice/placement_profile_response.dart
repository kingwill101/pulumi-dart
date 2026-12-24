// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_resource_placement_spec_response.dart';

/// The configuration profile for default ClusterResourcePlacement for placement.
class const PlacementProfileResponse({
  /// The default ClusterResourcePlacement policy configuration.
  final pulumi.Input<ClusterResourcePlacementSpecResponse?>?
  defaultClusterResourcePlacement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultClusterResourcePlacement':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterResourcePlacementSpecResponse,
            Map<String, dynamic>
          >(defaultClusterResourcePlacement, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultClusterResourcePlacement: pulumi.decodeOptionalObjectInput(
        map['defaultClusterResourcePlacement'],
        ClusterResourcePlacementSpecResponse.fromMap,
      ),
    );
  }
}
