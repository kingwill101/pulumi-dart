// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fleet_compute_configuration.dart';
import 'fleet_scaling_configuration.dart';
import 'fleet_status.dart';
import 'fleet_vpc_config.dart';

/// Input properties used for looking up and filtering Fleet resources.
class const FleetState({
  /// ARN of the Fleet.
  final pulumi.Input<String?>? arn,

  /// Number of machines allocated to the ﬂeet.
  final pulumi.Input<int?>? baseCapacity,

  /// The compute configuration of the compute fleet. This is only required if `computeType` is set to `ATTRIBUTE_BASED_COMPUTE` or `CUSTOM_INSTANCE_TYPE`. See `computeConfiguration` below.
  final pulumi.Input<FleetComputeConfiguration?>? computeConfiguration,

  /// Compute resources the compute fleet uses. See [compute types](https://docs.aws.amazon.com/codebuild/latest/userguide/build-env-ref-compute-types.html#environment.types) for more information and valid values.
  final pulumi.Input<String?>? computeType,

  /// Creation time of the fleet.
  final pulumi.Input<String?>? created,

  /// Environment type of the compute fleet. See [environment types](https://docs.aws.amazon.com/codebuild/latest/userguide/build-env-ref-compute-types.html#environment.types) for more information and valid values.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? environmentType,

  /// The service role associated with the compute fleet.
  final pulumi.Input<String?>? fleetServiceRole,

  /// AMI of the compute fleet.
  final pulumi.Input<String?>? imageId,

  /// Last modification time of the fleet.
  final pulumi.Input<String?>? lastModified,

  /// Fleet name.
  final pulumi.Input<String?>? name,

  /// Overflow behavior for compute fleet. Valid values: `ON_DEMAND`, `QUEUE`.
  final pulumi.Input<String?>? overflowBehavior,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration block. This option is only valid when your overflow behavior is `QUEUE`. See `scalingConfiguration` below.
  final pulumi.Input<FleetScalingConfiguration?>? scalingConfiguration,

  /// Nested attribute containing information about the current status of the fleet.
  final pulumi.Input<List<FleetStatus>?>? statuses,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Configuration block. See `vpcConfig` below.
  final pulumi.Input<List<FleetVpcConfig>?>? vpcConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'baseCapacity': ?baseCapacity,
      'computeConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FleetComputeConfiguration,
            Map<String, dynamic>
          >(computeConfiguration, (value) => value.toMap()),
      'computeType': ?computeType,
      'created': ?created,
      'environmentType': ?environmentType,
      'fleetServiceRole': ?fleetServiceRole,
      'imageId': ?imageId,
      'lastModified': ?lastModified,
      'name': ?name,
      'overflowBehavior': ?overflowBehavior,
      'region': ?region,
      'scalingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FleetScalingConfiguration,
            Map<String, dynamic>
          >(scalingConfiguration, (value) => value.toMap()),
      'statuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<FleetStatus>,
            List<Map<String, dynamic>>
          >(
            statuses,
            (value) =>
                pulumi.Input.encodeList<FleetStatus, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'vpcConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<FleetVpcConfig>,
            List<Map<String, dynamic>>
          >(
            vpcConfigs,
            (value) =>
                pulumi.Input.encodeList<FleetVpcConfig, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      baseCapacity: pulumi.decodeOptionalInput(
        map['baseCapacity'],
        pulumi.decodeInt,
      ),
      computeConfiguration: pulumi.decodeOptionalObjectInput(
        map['computeConfiguration'],
        FleetComputeConfiguration.fromMap,
      ),
      computeType: pulumi.decodeOptionalInput(
        map['computeType'],
        pulumi.decodeString,
      ),
      created: pulumi.decodeOptionalInput(map['created'], pulumi.decodeString),
      environmentType: pulumi.decodeOptionalInput(
        map['environmentType'],
        pulumi.decodeString,
      ),
      fleetServiceRole: pulumi.decodeOptionalInput(
        map['fleetServiceRole'],
        pulumi.decodeString,
      ),
      imageId: pulumi.decodeOptionalInput(map['imageId'], pulumi.decodeString),
      lastModified: pulumi.decodeOptionalInput(
        map['lastModified'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      overflowBehavior: pulumi.decodeOptionalInput(
        map['overflowBehavior'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      scalingConfiguration: pulumi.decodeOptionalObjectInput(
        map['scalingConfiguration'],
        FleetScalingConfiguration.fromMap,
      ),
      statuses: pulumi.decodeOptionalInput(
        map['statuses'],
        (value) => pulumi.decodeObjectList(value, FleetStatus.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcConfigs: pulumi.decodeOptionalInput(
        map['vpcConfigs'],
        (value) => pulumi.decodeObjectList(value, FleetVpcConfig.fromMap),
      ),
    );
  }
}
