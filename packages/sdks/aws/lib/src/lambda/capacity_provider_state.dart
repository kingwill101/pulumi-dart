// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'capacity_provider_capacity_provider_scaling_config.dart';
import 'capacity_provider_instance_requirement.dart';
import 'capacity_provider_permissions_config.dart';
import 'capacity_provider_timeouts.dart';
import 'capacity_provider_vpc_config.dart';

/// Input properties used for looking up and filtering CapacityProvider resources.
class const CapacityProviderState({
  /// ARN of the Capacity Provider.
  final pulumi.Input<String?>? arn,

  /// Configuration block for scaling policy settings. See Capacity Provider Scaling Config below.
  final pulumi.Input<List<CapacityProviderCapacityProviderScalingConfig>?>?
  capacityProviderScalingConfigs,

  /// Configuration block for instance requirements settings. See Instance Requirements below.
  final pulumi.Input<List<CapacityProviderInstanceRequirement>?>?
  instanceRequirements,

  /// ARN of the KMS key used to encrypt the Capacity Provider.
  final pulumi.Input<String?>? kmsKeyArn,

  /// Name of the Capacity Provider.
  final pulumi.Input<String?>? name,

  /// Configuration block for permissions settings. See Permissions Config below.
  final pulumi.Input<CapacityProviderPermissionsConfig?>? permissionsConfig,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<CapacityProviderTimeouts?>? timeouts,

  /// Configuration block for VPC settings. See VPC Config below.
  ///
  /// The following arguments are optional:
  final pulumi.Input<CapacityProviderVpcConfig?>? vpcConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'capacityProviderScalingConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<CapacityProviderCapacityProviderScalingConfig>,
            List<Map<String, dynamic>>
          >(
            capacityProviderScalingConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  CapacityProviderCapacityProviderScalingConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'instanceRequirements':
          ?pulumi.Input.mapOptionalInputValue<
            List<CapacityProviderInstanceRequirement>,
            List<Map<String, dynamic>>
          >(
            instanceRequirements,
            (value) =>
                pulumi.Input.encodeList<
                  CapacityProviderInstanceRequirement,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'kmsKeyArn': ?kmsKeyArn,
      'name': ?name,
      'permissionsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            CapacityProviderPermissionsConfig,
            Map<String, dynamic>
          >(permissionsConfig, (value) => value.toMap()),
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            CapacityProviderTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'vpcConfig':
          ?pulumi.Input.mapOptionalInputValue<
            CapacityProviderVpcConfig,
            Map<String, dynamic>
          >(vpcConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      capacityProviderScalingConfigs: pulumi.decodeOptionalInput(
        map['capacityProviderScalingConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          CapacityProviderCapacityProviderScalingConfig.fromMap,
        ),
      ),
      instanceRequirements: pulumi.decodeOptionalInput(
        map['instanceRequirements'],
        (value) => pulumi.decodeObjectList(
          value,
          CapacityProviderInstanceRequirement.fromMap,
        ),
      ),
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      permissionsConfig: pulumi.decodeOptionalObjectInput(
        map['permissionsConfig'],
        CapacityProviderPermissionsConfig.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        CapacityProviderTimeouts.fromMap,
      ),
      vpcConfig: pulumi.decodeOptionalObjectInput(
        map['vpcConfig'],
        CapacityProviderVpcConfig.fromMap,
      ),
    );
  }
}
