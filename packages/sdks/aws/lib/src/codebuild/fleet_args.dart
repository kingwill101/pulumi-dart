// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fleet_compute_configuration.dart';
import 'fleet_scaling_configuration.dart';
import 'fleet_vpc_config.dart';

/// {@template pulumi_codebuild_fleet_fleet_args_doc}
/// The set of arguments for Fleet.
/// {@endtemplate}
/// {@macro pulumi_codebuild_fleet_fleet_args_doc}
class const FleetArgs({
  /// Number of machines allocated to the ﬂeet.
  required final pulumi.Input<int> baseCapacity,

  /// The compute configuration of the compute fleet. This is only required if `computeType` is set to `ATTRIBUTE_BASED_COMPUTE` or `CUSTOM_INSTANCE_TYPE`. See `computeConfiguration` below.
  final pulumi.Input<FleetComputeConfiguration?>? computeConfiguration,

  /// Compute resources the compute fleet uses. See [compute types](https://docs.aws.amazon.com/codebuild/latest/userguide/build-env-ref-compute-types.html#environment.types) for more information and valid values.
  required final pulumi.Input<String> computeType,

  /// Environment type of the compute fleet. See [environment types](https://docs.aws.amazon.com/codebuild/latest/userguide/build-env-ref-compute-types.html#environment.types) for more information and valid values.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> environmentType,

  /// The service role associated with the compute fleet.
  final pulumi.Input<String?>? fleetServiceRole,

  /// AMI of the compute fleet.
  final pulumi.Input<String?>? imageId,

  /// Fleet name.
  final pulumi.Input<String?>? name,

  /// Overflow behavior for compute fleet. Valid values: `ON_DEMAND`, `QUEUE`.
  final pulumi.Input<String?>? overflowBehavior,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration block. This option is only valid when your overflow behavior is `QUEUE`. See `scalingConfiguration` below.
  final pulumi.Input<FleetScalingConfiguration?>? scalingConfiguration,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Configuration block. See `vpcConfig` below.
  final pulumi.Input<List<FleetVpcConfig>?>? vpcConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseCapacity': baseCapacity,
      'computeConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FleetComputeConfiguration,
            Map<String, dynamic>
          >(computeConfiguration, (value) => value.toMap()),
      'computeType': computeType,
      'environmentType': environmentType,
      'fleetServiceRole': ?fleetServiceRole,
      'imageId': ?imageId,
      'name': ?name,
      'overflowBehavior': ?overflowBehavior,
      'region': ?region,
      'scalingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FleetScalingConfiguration,
            Map<String, dynamic>
          >(scalingConfiguration, (value) => value.toMap()),
      'tags': ?tags,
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
      baseCapacity: pulumi.decodeInput(map['baseCapacity'], pulumi.decodeInt),
      computeConfiguration: pulumi.decodeOptionalObjectInput(
        map['computeConfiguration'],
        FleetComputeConfiguration.fromMap,
      ),
      computeType: pulumi.decodeInput(map['computeType'], pulumi.decodeString),
      environmentType: pulumi.decodeInput(
        map['environmentType'],
        pulumi.decodeString,
      ),
      fleetServiceRole: pulumi.decodeOptionalInput(
        map['fleetServiceRole'],
        pulumi.decodeString,
      ),
      imageId: pulumi.decodeOptionalInput(map['imageId'], pulumi.decodeString),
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
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcConfigs: pulumi.decodeOptionalInput(
        map['vpcConfigs'],
        (value) => pulumi.decodeObjectList(value, FleetVpcConfig.fromMap),
      ),
    );
  }
}
