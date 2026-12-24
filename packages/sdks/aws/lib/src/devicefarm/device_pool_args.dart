// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'device_pool_rule.dart';

/// {@template pulumi_devicefarm_device_pool_device_pool_args_doc}
/// The set of arguments for DevicePool.
/// {@endtemplate}
/// {@macro pulumi_devicefarm_device_pool_device_pool_args_doc}
class const DevicePoolArgs({
  /// The device pool's description.
  final pulumi.Input<String?>? description,

  /// The number of devices that Device Farm can add to your device pool.
  final pulumi.Input<int?>? maxDevices,

  /// The name of the Device Pool
  final pulumi.Input<String?>? name,

  /// The ARN of the project for the device pool.
  required final pulumi.Input<String> projectArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The device pool's rules. See Rule.
  required final pulumi.Input<List<DevicePoolRule>> rules,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'maxDevices': ?maxDevices,
      'name': ?name,
      'projectArn': projectArn,
      'region': ?region,
      'rules':
          pulumi.Input.mapInputValue<
            List<DevicePoolRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<DevicePoolRule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      maxDevices: pulumi.decodeOptionalInput(
        map['maxDevices'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      projectArn: pulumi.decodeInput(map['projectArn'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      rules: pulumi.decodeInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, DevicePoolRule.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
