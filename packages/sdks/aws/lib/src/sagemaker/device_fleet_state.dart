// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'device_fleet_output_config.dart';

/// Input properties used for looking up and filtering DeviceFleet resources.
class const DeviceFleetState({
  /// ARN assigned by AWS to this Device Fleet.
  final pulumi.Input<String?>? arn,

  /// A description of the fleet.
  final pulumi.Input<String?>? description,

  /// The name of the Device Fleet (must be unique).
  final pulumi.Input<String?>? deviceFleetName,

  /// Whether to create an AWS IoT Role Alias during device fleet creation. The name of the role alias generated will match this pattern: "SageMakerEdge-{DeviceFleetName}".
  final pulumi.Input<bool?>? enableIotRoleAlias,
  final pulumi.Input<String?>? iotRoleAlias,

  /// Specifies details about the repository. see Output Config details below.
  final pulumi.Input<DeviceFleetOutputConfig?>? outputConfig,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN that has access to AWS Internet of Things (IoT).
  final pulumi.Input<String?>? roleArn,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'deviceFleetName': ?deviceFleetName,
      'enableIotRoleAlias': ?enableIotRoleAlias,
      'iotRoleAlias': ?iotRoleAlias,
      'outputConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DeviceFleetOutputConfig,
            Map<String, dynamic>
          >(outputConfig, (value) => value.toMap()),
      'region': ?region,
      'roleArn': ?roleArn,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      deviceFleetName: pulumi.decodeOptionalInput(
        map['deviceFleetName'],
        pulumi.decodeString,
      ),
      enableIotRoleAlias: pulumi.decodeOptionalInput(
        map['enableIotRoleAlias'],
        pulumi.decodeBool,
      ),
      iotRoleAlias: pulumi.decodeOptionalInput(
        map['iotRoleAlias'],
        pulumi.decodeString,
      ),
      outputConfig: pulumi.decodeOptionalObjectInput(
        map['outputConfig'],
        DeviceFleetOutputConfig.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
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
