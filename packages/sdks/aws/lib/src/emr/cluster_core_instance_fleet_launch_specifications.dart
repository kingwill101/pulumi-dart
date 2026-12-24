// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_core_instance_fleet_launch_specifications_on_demand_specification.dart';
import 'cluster_core_instance_fleet_launch_specifications_spot_specification.dart';

class const ClusterCoreInstanceFleetLaunchSpecifications({
  /// Configuration block for on demand instances launch specifications.
  final pulumi.Input<
    List<ClusterCoreInstanceFleetLaunchSpecificationsOnDemandSpecification>?
  >?
  onDemandSpecifications,

  /// Configuration block for spot instances launch specifications.
  final pulumi.Input<
    List<ClusterCoreInstanceFleetLaunchSpecificationsSpotSpecification>?
  >?
  spotSpecifications,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'onDemandSpecifications':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ClusterCoreInstanceFleetLaunchSpecificationsOnDemandSpecification
            >,
            List<Map<String, dynamic>>
          >(
            onDemandSpecifications,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterCoreInstanceFleetLaunchSpecificationsOnDemandSpecification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'spotSpecifications':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterCoreInstanceFleetLaunchSpecificationsSpotSpecification>,
            List<Map<String, dynamic>>
          >(
            spotSpecifications,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterCoreInstanceFleetLaunchSpecificationsSpotSpecification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      onDemandSpecifications: pulumi.decodeOptionalInput(
        map['onDemandSpecifications'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterCoreInstanceFleetLaunchSpecificationsOnDemandSpecification
              .fromMap,
        ),
      ),
      spotSpecifications: pulumi.decodeOptionalInput(
        map['spotSpecifications'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterCoreInstanceFleetLaunchSpecificationsSpotSpecification.fromMap,
        ),
      ),
    );
  }
}
