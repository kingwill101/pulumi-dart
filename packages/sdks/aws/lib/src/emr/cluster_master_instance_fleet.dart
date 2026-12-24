// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_master_instance_fleet_instance_type_config.dart';
import 'cluster_master_instance_fleet_launch_specifications.dart';

class const ClusterMasterInstanceFleet({
  /// ID of the cluster.
  final pulumi.Input<String?>? id,

  /// Configuration block for instance fleet.
  final pulumi.Input<List<ClusterMasterInstanceFleetInstanceTypeConfig>?>?
  instanceTypeConfigs,

  /// Configuration block for launch specification.
  final pulumi.Input<ClusterMasterInstanceFleetLaunchSpecifications?>?
  launchSpecifications,

  /// Friendly name given to the instance fleet.
  final pulumi.Input<String?>? name,
  final pulumi.Input<int?>? provisionedOnDemandCapacity,
  final pulumi.Input<int?>? provisionedSpotCapacity,

  /// Target capacity of On-Demand units for the instance fleet, which determines how many On-Demand instances to provision.
  final pulumi.Input<int?>? targetOnDemandCapacity,

  /// Target capacity of Spot units for the instance fleet, which determines how many Spot instances to provision.
  final pulumi.Input<int?>? targetSpotCapacity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'instanceTypeConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterMasterInstanceFleetInstanceTypeConfig>,
            List<Map<String, dynamic>>
          >(
            instanceTypeConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterMasterInstanceFleetInstanceTypeConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'launchSpecifications':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterMasterInstanceFleetLaunchSpecifications,
            Map<String, dynamic>
          >(launchSpecifications, (value) => value.toMap()),
      'name': ?name,
      'provisionedOnDemandCapacity': ?provisionedOnDemandCapacity,
      'provisionedSpotCapacity': ?provisionedSpotCapacity,
      'targetOnDemandCapacity': ?targetOnDemandCapacity,
      'targetSpotCapacity': ?targetSpotCapacity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      instanceTypeConfigs: pulumi.decodeOptionalInput(
        map['instanceTypeConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterMasterInstanceFleetInstanceTypeConfig.fromMap,
        ),
      ),
      launchSpecifications: pulumi.decodeOptionalObjectInput(
        map['launchSpecifications'],
        ClusterMasterInstanceFleetLaunchSpecifications.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      provisionedOnDemandCapacity: pulumi.decodeOptionalInput(
        map['provisionedOnDemandCapacity'],
        pulumi.decodeInt,
      ),
      provisionedSpotCapacity: pulumi.decodeOptionalInput(
        map['provisionedSpotCapacity'],
        pulumi.decodeInt,
      ),
      targetOnDemandCapacity: pulumi.decodeOptionalInput(
        map['targetOnDemandCapacity'],
        pulumi.decodeInt,
      ),
      targetSpotCapacity: pulumi.decodeOptionalInput(
        map['targetSpotCapacity'],
        pulumi.decodeInt,
      ),
    );
  }
}
