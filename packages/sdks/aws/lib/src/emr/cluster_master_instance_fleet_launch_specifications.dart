// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_master_instance_fleet_launch_specifications_on_demand_specification.dart';
import 'cluster_master_instance_fleet_launch_specifications_spot_specification.dart';

class const ClusterMasterInstanceFleetLaunchSpecifications({
  /// Configuration block for on demand instances launch specifications.
  final pulumi.Input<
    List<ClusterMasterInstanceFleetLaunchSpecificationsOnDemandSpecification>?
  >?
  onDemandSpecifications,

  /// Configuration block for spot instances launch specifications.
  final pulumi.Input<
    List<ClusterMasterInstanceFleetLaunchSpecificationsSpotSpecification>?
  >?
  spotSpecifications,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'onDemandSpecifications':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ClusterMasterInstanceFleetLaunchSpecificationsOnDemandSpecification
            >,
            List<Map<String, dynamic>>
          >(
            onDemandSpecifications,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterMasterInstanceFleetLaunchSpecificationsOnDemandSpecification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'spotSpecifications':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ClusterMasterInstanceFleetLaunchSpecificationsSpotSpecification
            >,
            List<Map<String, dynamic>>
          >(
            spotSpecifications,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterMasterInstanceFleetLaunchSpecificationsSpotSpecification,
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
          ClusterMasterInstanceFleetLaunchSpecificationsOnDemandSpecification
              .fromMap,
        ),
      ),
      spotSpecifications: pulumi.decodeOptionalInput(
        map['spotSpecifications'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterMasterInstanceFleetLaunchSpecificationsSpotSpecification
              .fromMap,
        ),
      ),
    );
  }
}
