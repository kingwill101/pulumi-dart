// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'spot_fleet_request_launch_specification.dart';
import 'spot_fleet_request_launch_template_config.dart';
import 'spot_fleet_request_spot_maintenance_strategies.dart';

/// Input properties used for looking up and filtering SpotFleetRequest resources.
class const SpotFleetRequestState({
  /// Indicates how to allocate the target capacity across
  /// the Spot pools specified by the Spot fleet request. Valid values: `lowestPrice`, `diversified`, `capacityOptimized`, `capacityOptimizedPrioritized`, and `priceCapacityOptimized`. The default is
  /// `lowestPrice`.
  final pulumi.Input<String?>? allocationStrategy,
  final pulumi.Input<String?>? clientToken,

  /// Reserved.
  final pulumi.Input<String?>? context,

  /// Indicates whether running Spot
  /// instances should be terminated if the target capacity of the Spot fleet
  /// request is decreased below the current size of the Spot fleet.
  final pulumi.Input<String?>? excessCapacityTerminationPolicy,

  /// The type of fleet request. Indicates whether the Spot Fleet only requests the target
  /// capacity or also attempts to maintain it. Default is `maintain`.
  final pulumi.Input<String?>? fleetType,

  /// Grants the Spot fleet permission to terminate
  /// Spot instances on your behalf when you cancel its Spot fleet request using
  /// CancelSpotFleetRequests or when the Spot fleet request expires, if you set
  /// terminateInstancesWithExpiration.
  final pulumi.Input<String?>? iamFleetRole,

  /// Indicates whether a Spot
  /// instance stops or terminates when it is interrupted. Default is
  /// `terminate`.
  final pulumi.Input<String?>? instanceInterruptionBehaviour,

  /// The number of Spot pools across which to allocate your target Spot capacity.
  /// Valid only when `allocationStrategy` is set to `lowestPrice`. Spot Fleet selects
  /// the cheapest Spot pools and evenly allocates your target Spot capacity across
  /// the number of Spot pools that you specify.
  final pulumi.Input<int?>? instancePoolsToUseCount,

  /// Used to define the launch configuration of the
  /// spot-fleet request. Can be specified multiple times to define different bids
  /// across different markets and instance types. Conflicts with `launchTemplateConfig`. At least one of `launchSpecification` or `launchTemplateConfig` is required.
  ///
  /// **Note**: This takes in similar but not
  /// identical inputs as `aws.ec2.Instance`.  There are limitations on
  /// what you can specify. See the list of officially supported inputs in the
  /// [reference documentation](http://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_SpotFleetLaunchSpecification.html). Any normal `aws.ec2.Instance` parameter that corresponds to those inputs may be used and it have
  /// a additional parameter `iamInstanceProfileArn` takes `aws.iam.InstanceProfile` attribute `arn` as input.
  final pulumi.Input<List<SpotFleetRequestLaunchSpecification>?>?
  launchSpecifications,

  /// Launch template configuration block. See Launch Template Configs below for more details. Conflicts with `launchSpecification`. At least one of `launchSpecification` or `launchTemplateConfig` is required.
  final pulumi.Input<List<SpotFleetRequestLaunchTemplateConfig>?>?
  launchTemplateConfigs,

  /// A list of elastic load balancer names to add to the Spot fleet.
  final pulumi.Input<List<String>?>? loadBalancers,

  /// The order of the launch template overrides to use in fulfilling On-Demand capacity. the possible values are: `lowestPrice` and `prioritized`. the default is `lowestPrice`.
  final pulumi.Input<String?>? onDemandAllocationStrategy,

  /// The maximum amount per hour for On-Demand Instances that you're willing to pay. When the maximum amount you're willing to pay is reached, the fleet stops launching instances even if it hasn’t met the target capacity.
  final pulumi.Input<String?>? onDemandMaxTotalPrice,

  /// The number of On-Demand units to request. If the request type is `maintain`, you can specify a target capacity of 0 and add capacity later.
  final pulumi.Input<int?>? onDemandTargetCapacity,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Indicates whether Spot fleet should replace unhealthy instances. Default `false`.
  final pulumi.Input<bool?>? replaceUnhealthyInstances,

  /// Nested argument containing maintenance strategies for managing your Spot Instances that are at an elevated risk of being interrupted. Defined below.
  final pulumi.Input<SpotFleetRequestSpotMaintenanceStrategies?>?
  spotMaintenanceStrategies,

  /// The maximum bid price per unit hour.
  final pulumi.Input<String?>? spotPrice,

  /// The state of the Spot fleet request.
  final pulumi.Input<String?>? spotRequestState,

  /// A map of tags to assign to the resource. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// The number of units to request. You can choose to set the
  /// target capacity in terms of instances or a performance characteristic that is
  /// important to your application workload, such as vCPUs, memory, or I/O.
  final pulumi.Input<int?>? targetCapacity,

  /// The unit for the target capacity. This can only be done with `instanceRequirements` defined
  final pulumi.Input<String?>? targetCapacityUnitType,

  /// A list of `aws.alb.TargetGroup` ARNs, for use with Application Load Balancing.
  final pulumi.Input<List<String>?>? targetGroupArns,

  /// Indicates whether running Spot
  /// instances should be terminated when the resource is deleted (and the Spot fleet request cancelled).
  /// If no value is specified, the value of the `terminateInstancesWithExpiration` argument is used.
  final pulumi.Input<String?>? terminateInstancesOnDelete,

  /// Indicates whether running Spot
  /// instances should be terminated when the Spot fleet request expires.
  final pulumi.Input<bool?>? terminateInstancesWithExpiration,

  /// The start date and time of the request, in UTC [RFC3339](https://tools.ietf.org/html/rfc3339#section-5.8) format(for example, YYYY-MM-DDTHH:MM:SSZ). The default is to start fulfilling the request immediately.
  final pulumi.Input<String?>? validFrom,

  /// The end date and time of the request, in UTC [RFC3339](https://tools.ietf.org/html/rfc3339#section-5.8) format(for example, YYYY-MM-DDTHH:MM:SSZ). At this point, no new Spot instance requests are placed or enabled to fulfill the request.
  final pulumi.Input<String?>? validUntil,

  /// If set, this provider will
  /// wait for the Spot Request to be fulfilled, and will throw an error if the
  /// timeout of 10m is reached.
  final pulumi.Input<bool?>? waitForFulfillment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationStrategy': ?allocationStrategy,
      'clientToken': ?clientToken,
      'context': ?context,
      'excessCapacityTerminationPolicy': ?excessCapacityTerminationPolicy,
      'fleetType': ?fleetType,
      'iamFleetRole': ?iamFleetRole,
      'instanceInterruptionBehaviour': ?instanceInterruptionBehaviour,
      'instancePoolsToUseCount': ?instancePoolsToUseCount,
      'launchSpecifications':
          ?pulumi.Input.mapOptionalInputValue<
            List<SpotFleetRequestLaunchSpecification>,
            List<Map<String, dynamic>>
          >(
            launchSpecifications,
            (value) =>
                pulumi.Input.encodeList<
                  SpotFleetRequestLaunchSpecification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'launchTemplateConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<SpotFleetRequestLaunchTemplateConfig>,
            List<Map<String, dynamic>>
          >(
            launchTemplateConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  SpotFleetRequestLaunchTemplateConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'loadBalancers': ?loadBalancers,
      'onDemandAllocationStrategy': ?onDemandAllocationStrategy,
      'onDemandMaxTotalPrice': ?onDemandMaxTotalPrice,
      'onDemandTargetCapacity': ?onDemandTargetCapacity,
      'region': ?region,
      'replaceUnhealthyInstances': ?replaceUnhealthyInstances,
      'spotMaintenanceStrategies':
          ?pulumi.Input.mapOptionalInputValue<
            SpotFleetRequestSpotMaintenanceStrategies,
            Map<String, dynamic>
          >(spotMaintenanceStrategies, (value) => value.toMap()),
      'spotPrice': ?spotPrice,
      'spotRequestState': ?spotRequestState,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'targetCapacity': ?targetCapacity,
      'targetCapacityUnitType': ?targetCapacityUnitType,
      'targetGroupArns': ?targetGroupArns,
      'terminateInstancesOnDelete': ?terminateInstancesOnDelete,
      'terminateInstancesWithExpiration': ?terminateInstancesWithExpiration,
      'validFrom': ?validFrom,
      'validUntil': ?validUntil,
      'waitForFulfillment': ?waitForFulfillment,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationStrategy: pulumi.decodeOptionalInput(
        map['allocationStrategy'],
        pulumi.decodeString,
      ),
      clientToken: pulumi.decodeOptionalInput(
        map['clientToken'],
        pulumi.decodeString,
      ),
      context: pulumi.decodeOptionalInput(map['context'], pulumi.decodeString),
      excessCapacityTerminationPolicy: pulumi.decodeOptionalInput(
        map['excessCapacityTerminationPolicy'],
        pulumi.decodeString,
      ),
      fleetType: pulumi.decodeOptionalInput(
        map['fleetType'],
        pulumi.decodeString,
      ),
      iamFleetRole: pulumi.decodeOptionalInput(
        map['iamFleetRole'],
        pulumi.decodeString,
      ),
      instanceInterruptionBehaviour: pulumi.decodeOptionalInput(
        map['instanceInterruptionBehaviour'],
        pulumi.decodeString,
      ),
      instancePoolsToUseCount: pulumi.decodeOptionalInput(
        map['instancePoolsToUseCount'],
        pulumi.decodeInt,
      ),
      launchSpecifications: pulumi.decodeOptionalInput(
        map['launchSpecifications'],
        (value) => pulumi.decodeObjectList(
          value,
          SpotFleetRequestLaunchSpecification.fromMap,
        ),
      ),
      launchTemplateConfigs: pulumi.decodeOptionalInput(
        map['launchTemplateConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          SpotFleetRequestLaunchTemplateConfig.fromMap,
        ),
      ),
      loadBalancers: pulumi.decodeOptionalInput(
        map['loadBalancers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      onDemandAllocationStrategy: pulumi.decodeOptionalInput(
        map['onDemandAllocationStrategy'],
        pulumi.decodeString,
      ),
      onDemandMaxTotalPrice: pulumi.decodeOptionalInput(
        map['onDemandMaxTotalPrice'],
        pulumi.decodeString,
      ),
      onDemandTargetCapacity: pulumi.decodeOptionalInput(
        map['onDemandTargetCapacity'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      replaceUnhealthyInstances: pulumi.decodeOptionalInput(
        map['replaceUnhealthyInstances'],
        pulumi.decodeBool,
      ),
      spotMaintenanceStrategies: pulumi.decodeOptionalObjectInput(
        map['spotMaintenanceStrategies'],
        SpotFleetRequestSpotMaintenanceStrategies.fromMap,
      ),
      spotPrice: pulumi.decodeOptionalInput(
        map['spotPrice'],
        pulumi.decodeString,
      ),
      spotRequestState: pulumi.decodeOptionalInput(
        map['spotRequestState'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetCapacity: pulumi.decodeOptionalInput(
        map['targetCapacity'],
        pulumi.decodeInt,
      ),
      targetCapacityUnitType: pulumi.decodeOptionalInput(
        map['targetCapacityUnitType'],
        pulumi.decodeString,
      ),
      targetGroupArns: pulumi.decodeOptionalInput(
        map['targetGroupArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      terminateInstancesOnDelete: pulumi.decodeOptionalInput(
        map['terminateInstancesOnDelete'],
        pulumi.decodeString,
      ),
      terminateInstancesWithExpiration: pulumi.decodeOptionalInput(
        map['terminateInstancesWithExpiration'],
        pulumi.decodeBool,
      ),
      validFrom: pulumi.decodeOptionalInput(
        map['validFrom'],
        pulumi.decodeString,
      ),
      validUntil: pulumi.decodeOptionalInput(
        map['validUntil'],
        pulumi.decodeString,
      ),
      waitForFulfillment: pulumi.decodeOptionalInput(
        map['waitForFulfillment'],
        pulumi.decodeBool,
      ),
    );
  }
}
