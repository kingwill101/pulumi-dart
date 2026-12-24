// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'device_fleet_output_config.dart';

/// {@template pulumi_sagemaker_device_fleet_device_fleet_args_doc}
/// The set of arguments for DeviceFleet.
/// {@endtemplate}
/// {@macro pulumi_sagemaker_device_fleet_device_fleet_args_doc}
class const DeviceFleetArgs({
  /// A description of the fleet.
  final pulumi.Input<String?>? description,

  /// The name of the Device Fleet (must be unique).
  required final pulumi.Input<String> deviceFleetName,

  /// Whether to create an AWS IoT Role Alias during device fleet creation. The name of the role alias generated will match this pattern: "SageMakerEdge-{DeviceFleetName}".
  final pulumi.Input<bool?>? enableIotRoleAlias,

  /// Specifies details about the repository. see Output Config details below.
  required final pulumi.Input<DeviceFleetOutputConfig> outputConfig,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN that has access to AWS Internet of Things (IoT).
  required final pulumi.Input<String> roleArn,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'deviceFleetName': deviceFleetName,
      'enableIotRoleAlias': ?enableIotRoleAlias,
      'outputConfig':
          pulumi.Input.mapInputValue<
            DeviceFleetOutputConfig,
            Map<String, dynamic>
          >(outputConfig, (value) => value.toMap()),
      'region': ?region,
      'roleArn': roleArn,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      deviceFleetName: pulumi.decodeInput(
        map['deviceFleetName'],
        pulumi.decodeString,
      ),
      enableIotRoleAlias: pulumi.decodeOptionalInput(
        map['enableIotRoleAlias'],
        pulumi.decodeBool,
      ),
      outputConfig: pulumi.decodeObjectInput(
        map['outputConfig'],
        DeviceFleetOutputConfig.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
