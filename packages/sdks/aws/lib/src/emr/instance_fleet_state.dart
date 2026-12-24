// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_fleet_instance_type_config.dart';
import 'instance_fleet_launch_specifications.dart';

/// Input properties used for looking up and filtering InstanceFleet resources.
class const InstanceFleetState({
  /// ID of the EMR Cluster to attach to. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? clusterId,

  /// Configuration block for instance fleet
  final pulumi.Input<List<InstanceFleetInstanceTypeConfig>?>?
  instanceTypeConfigs,

  /// Configuration block for launch specification
  final pulumi.Input<InstanceFleetLaunchSpecifications?>? launchSpecifications,

  /// Friendly name given to the instance fleet.
  final pulumi.Input<String?>? name,

  /// The number of On-Demand units that have been provisioned for the instance
  /// fleet to fulfill TargetOnDemandCapacity. This provisioned capacity might be less than or greater than TargetOnDemandCapacity.
  final pulumi.Input<int?>? provisionedOnDemandCapacity,

  /// The number of Spot units that have been provisioned for this instance fleet
  /// to fulfill TargetSpotCapacity. This provisioned capacity might be less than or greater than TargetSpotCapacity.
  final pulumi.Input<int?>? provisionedSpotCapacity,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The target capacity of On-Demand units for the instance fleet, which determines how many On-Demand instances to provision.
  final pulumi.Input<int?>? targetOnDemandCapacity,

  /// The target capacity of Spot units for the instance fleet, which determines how many Spot instances to provision.
  final pulumi.Input<int?>? targetSpotCapacity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': ?clusterId,
      'instanceTypeConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceFleetInstanceTypeConfig>,
            List<Map<String, dynamic>>
          >(
            instanceTypeConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceFleetInstanceTypeConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'launchSpecifications':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceFleetLaunchSpecifications,
            Map<String, dynamic>
          >(launchSpecifications, (value) => value.toMap()),
      'name': ?name,
      'provisionedOnDemandCapacity': ?provisionedOnDemandCapacity,
      'provisionedSpotCapacity': ?provisionedSpotCapacity,
      'region': ?region,
      'targetOnDemandCapacity': ?targetOnDemandCapacity,
      'targetSpotCapacity': ?targetSpotCapacity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeOptionalInput(
        map['clusterId'],
        pulumi.decodeString,
      ),
      instanceTypeConfigs: pulumi.decodeOptionalInput(
        map['instanceTypeConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          InstanceFleetInstanceTypeConfig.fromMap,
        ),
      ),
      launchSpecifications: pulumi.decodeOptionalObjectInput(
        map['launchSpecifications'],
        InstanceFleetLaunchSpecifications.fromMap,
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
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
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
