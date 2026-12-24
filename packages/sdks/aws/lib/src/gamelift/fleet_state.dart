// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fleet_certificate_configuration.dart';
import 'fleet_ec2_inbound_permission.dart';
import 'fleet_resource_creation_limit_policy.dart';
import 'fleet_runtime_configuration.dart';

/// Input properties used for looking up and filtering Fleet resources.
class const FleetState({
  /// Fleet ARN.
  final pulumi.Input<String?>? arn,

  /// Build ARN.
  final pulumi.Input<String?>? buildArn,

  /// ID of the GameLift Build to be deployed on the fleet. Conflicts with `scriptId`.
  final pulumi.Input<String?>? buildId,

  /// Prompts GameLift to generate a TLS/SSL certificate for the fleet. See certificate_configuration.
  final pulumi.Input<FleetCertificateConfiguration?>? certificateConfiguration,

  /// Human-readable description of the fleet.
  final pulumi.Input<String?>? description,

  /// Range of IP addresses and port settings that permit inbound traffic to access server processes running on the fleet. See below.
  final pulumi.Input<List<FleetEc2InboundPermission>?>? ec2InboundPermissions,

  /// Name of an EC2 instance typeE.g., `t2.micro`
  final pulumi.Input<String?>? ec2InstanceType,

  /// Type of fleet. This value must be `ON_DEMAND` or `SPOT`. Defaults to `ON_DEMAND`.
  final pulumi.Input<String?>? fleetType,

  /// ARN of an IAM role that instances in the fleet can assume.
  final pulumi.Input<String?>? instanceRoleArn,

  /// List of paths from which the fleet captures logs.
  final pulumi.Input<List<String>?>? logPaths,

  /// List of names of metric groups to add this fleet to. A metric group tracks metrics across all fleets in the group. Defaults to `default`.
  final pulumi.Input<List<String>?>? metricGroups,

  /// Name of the fleet.
  final pulumi.Input<String?>? name,

  /// Game session protection policy to apply to all instances in this fleetE.g., `FullProtection`. Defaults to `NoProtection`.
  final pulumi.Input<String?>? newGameSessionProtectionPolicy,

  /// Operating system of the fleet's computing resources.
  final pulumi.Input<String?>? operatingSystem,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Policy that limits the number of game sessions an individual player can create over a span of time for this fleet. See below.
  final pulumi.Input<FleetResourceCreationLimitPolicy?>?
  resourceCreationLimitPolicy,

  /// Instructions for launching server processes on each instance in the fleet. See below.
  final pulumi.Input<FleetRuntimeConfiguration?>? runtimeConfiguration,

  /// Script ARN.
  final pulumi.Input<String?>? scriptArn,

  /// ID of the GameLift Script to be deployed on the fleet. Conflicts with `buildId`.
  final pulumi.Input<String?>? scriptId,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'buildArn': ?buildArn,
      'buildId': ?buildId,
      'certificateConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FleetCertificateConfiguration,
            Map<String, dynamic>
          >(certificateConfiguration, (value) => value.toMap()),
      'description': ?description,
      'ec2InboundPermissions':
          ?pulumi.Input.mapOptionalInputValue<
            List<FleetEc2InboundPermission>,
            List<Map<String, dynamic>>
          >(
            ec2InboundPermissions,
            (value) =>
                pulumi.Input.encodeList<
                  FleetEc2InboundPermission,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ec2InstanceType': ?ec2InstanceType,
      'fleetType': ?fleetType,
      'instanceRoleArn': ?instanceRoleArn,
      'logPaths': ?logPaths,
      'metricGroups': ?metricGroups,
      'name': ?name,
      'newGameSessionProtectionPolicy': ?newGameSessionProtectionPolicy,
      'operatingSystem': ?operatingSystem,
      'region': ?region,
      'resourceCreationLimitPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            FleetResourceCreationLimitPolicy,
            Map<String, dynamic>
          >(resourceCreationLimitPolicy, (value) => value.toMap()),
      'runtimeConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FleetRuntimeConfiguration,
            Map<String, dynamic>
          >(runtimeConfiguration, (value) => value.toMap()),
      'scriptArn': ?scriptArn,
      'scriptId': ?scriptId,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      buildArn: pulumi.decodeOptionalInput(
        map['buildArn'],
        pulumi.decodeString,
      ),
      buildId: pulumi.decodeOptionalInput(map['buildId'], pulumi.decodeString),
      certificateConfiguration: pulumi.decodeOptionalObjectInput(
        map['certificateConfiguration'],
        FleetCertificateConfiguration.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      ec2InboundPermissions: pulumi.decodeOptionalInput(
        map['ec2InboundPermissions'],
        (value) =>
            pulumi.decodeObjectList(value, FleetEc2InboundPermission.fromMap),
      ),
      ec2InstanceType: pulumi.decodeOptionalInput(
        map['ec2InstanceType'],
        pulumi.decodeString,
      ),
      fleetType: pulumi.decodeOptionalInput(
        map['fleetType'],
        pulumi.decodeString,
      ),
      instanceRoleArn: pulumi.decodeOptionalInput(
        map['instanceRoleArn'],
        pulumi.decodeString,
      ),
      logPaths: pulumi.decodeOptionalInput(
        map['logPaths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      metricGroups: pulumi.decodeOptionalInput(
        map['metricGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      newGameSessionProtectionPolicy: pulumi.decodeOptionalInput(
        map['newGameSessionProtectionPolicy'],
        pulumi.decodeString,
      ),
      operatingSystem: pulumi.decodeOptionalInput(
        map['operatingSystem'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceCreationLimitPolicy: pulumi.decodeOptionalObjectInput(
        map['resourceCreationLimitPolicy'],
        FleetResourceCreationLimitPolicy.fromMap,
      ),
      runtimeConfiguration: pulumi.decodeOptionalObjectInput(
        map['runtimeConfiguration'],
        FleetRuntimeConfiguration.fromMap,
      ),
      scriptArn: pulumi.decodeOptionalInput(
        map['scriptArn'],
        pulumi.decodeString,
      ),
      scriptId: pulumi.decodeOptionalInput(
        map['scriptId'],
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
    );
  }
}
