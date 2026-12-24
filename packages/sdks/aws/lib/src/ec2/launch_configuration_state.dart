// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'launch_configuration_ebs_block_device.dart';
import 'launch_configuration_ephemeral_block_device.dart';
import 'launch_configuration_metadata_options.dart';
import 'launch_configuration_root_block_device.dart';

/// Input properties used for looking up and filtering LaunchConfiguration resources.
class const LaunchConfigurationState({
  /// ARN of the launch configuration.
  final pulumi.Input<String?>? arn,

  /// Associate a public IP address with an instance in a VPC.
  final pulumi.Input<bool?>? associatePublicIpAddress,

  /// Additional EBS block devices to attach to the instance. See Block Devices below for details.
  final pulumi.Input<List<LaunchConfigurationEbsBlockDevice>?>? ebsBlockDevices,

  /// If true, the launched EC2 instance will be EBS-optimized.
  final pulumi.Input<bool?>? ebsOptimized,

  /// Enables/disables detailed monitoring. This is enabled by default.
  final pulumi.Input<bool?>? enableMonitoring,

  /// Customize Ephemeral (also known as "Instance Store") volumes on the instance. See Block Devices below for details.
  final pulumi.Input<List<LaunchConfigurationEphemeralBlockDevice>?>?
  ephemeralBlockDevices,

  /// The name attribute of the IAM instance profile to associate with launched instances.
  final pulumi.Input<dynamic>? iamInstanceProfile,

  /// The EC2 image ID to launch.
  final pulumi.Input<String?>? imageId,

  /// The size of instance to launch.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? instanceType,

  /// The key name that should be used for the instance.
  final pulumi.Input<String?>? keyName,

  /// The metadata options for the instance.
  final pulumi.Input<LaunchConfigurationMetadataOptions?>? metadataOptions,

  /// The name of the launch configuration. If you leave this blank, this provider will auto-generate a unique name. Conflicts with `namePrefix`.
  final pulumi.Input<String?>? name,

  /// Creates a unique name beginning with the specified prefix. Conflicts with `name`.
  final pulumi.Input<String?>? namePrefix,

  /// The tenancy of the instance. Valid values are `default` or `dedicated`, see [AWS's Create Launch Configuration](http://docs.aws.amazon.com/AutoScaling/latest/APIReference/API_CreateLaunchConfiguration.html) for more details.
  final pulumi.Input<String?>? placementTenancy,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Customize details about the root block device of the instance. See Block Devices below for details.
  final pulumi.Input<LaunchConfigurationRootBlockDevice?>? rootBlockDevice,

  /// A list of associated security group IDs.
  final pulumi.Input<List<String>?>? securityGroups,

  /// The maximum price to use for reserving spot instances.
  final pulumi.Input<String?>? spotPrice,

  /// The user data to provide when launching the instance. Do not pass gzip-compressed data via this argument; see `userDataBase64` instead.
  final pulumi.Input<String?>? userData,

  /// Can be used instead of `userData` to pass base64-encoded binary data directly. Use this instead of `userData` whenever the value is not a valid UTF-8 string. For example, gzip-encoded user data must be base64-encoded and passed via this argument to avoid corruption.
  final pulumi.Input<String?>? userDataBase64,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'associatePublicIpAddress': ?associatePublicIpAddress,
      'ebsBlockDevices':
          ?pulumi.Input.mapOptionalInputValue<
            List<LaunchConfigurationEbsBlockDevice>,
            List<Map<String, dynamic>>
          >(
            ebsBlockDevices,
            (value) =>
                pulumi.Input.encodeList<
                  LaunchConfigurationEbsBlockDevice,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ebsOptimized': ?ebsOptimized,
      'enableMonitoring': ?enableMonitoring,
      'ephemeralBlockDevices':
          ?pulumi.Input.mapOptionalInputValue<
            List<LaunchConfigurationEphemeralBlockDevice>,
            List<Map<String, dynamic>>
          >(
            ephemeralBlockDevices,
            (value) =>
                pulumi.Input.encodeList<
                  LaunchConfigurationEphemeralBlockDevice,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'iamInstanceProfile': ?iamInstanceProfile,
      'imageId': ?imageId,
      'instanceType': ?instanceType,
      'keyName': ?keyName,
      'metadataOptions':
          ?pulumi.Input.mapOptionalInputValue<
            LaunchConfigurationMetadataOptions,
            Map<String, dynamic>
          >(metadataOptions, (value) => value.toMap()),
      'name': ?name,
      'namePrefix': ?namePrefix,
      'placementTenancy': ?placementTenancy,
      'region': ?region,
      'rootBlockDevice':
          ?pulumi.Input.mapOptionalInputValue<
            LaunchConfigurationRootBlockDevice,
            Map<String, dynamic>
          >(rootBlockDevice, (value) => value.toMap()),
      'securityGroups': ?securityGroups,
      'spotPrice': ?spotPrice,
      'userData': ?userData,
      'userDataBase64': ?userDataBase64,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      associatePublicIpAddress: pulumi.decodeOptionalInput(
        map['associatePublicIpAddress'],
        pulumi.decodeBool,
      ),
      ebsBlockDevices: pulumi.decodeOptionalInput(
        map['ebsBlockDevices'],
        (value) => pulumi.decodeObjectList(
          value,
          LaunchConfigurationEbsBlockDevice.fromMap,
        ),
      ),
      ebsOptimized: pulumi.decodeOptionalInput(
        map['ebsOptimized'],
        pulumi.decodeBool,
      ),
      enableMonitoring: pulumi.decodeOptionalInput(
        map['enableMonitoring'],
        pulumi.decodeBool,
      ),
      ephemeralBlockDevices: pulumi.decodeOptionalInput(
        map['ephemeralBlockDevices'],
        (value) => pulumi.decodeObjectList(
          value,
          LaunchConfigurationEphemeralBlockDevice.fromMap,
        ),
      ),
      iamInstanceProfile: pulumi.decodeOptionalInput(
        map['iamInstanceProfile'],
        (value) => value,
      ),
      imageId: pulumi.decodeOptionalInput(map['imageId'], pulumi.decodeString),
      instanceType: pulumi.decodeOptionalInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      keyName: pulumi.decodeOptionalInput(map['keyName'], pulumi.decodeString),
      metadataOptions: pulumi.decodeOptionalObjectInput(
        map['metadataOptions'],
        LaunchConfigurationMetadataOptions.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namePrefix: pulumi.decodeOptionalInput(
        map['namePrefix'],
        pulumi.decodeString,
      ),
      placementTenancy: pulumi.decodeOptionalInput(
        map['placementTenancy'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      rootBlockDevice: pulumi.decodeOptionalObjectInput(
        map['rootBlockDevice'],
        LaunchConfigurationRootBlockDevice.fromMap,
      ),
      securityGroups: pulumi.decodeOptionalInput(
        map['securityGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      spotPrice: pulumi.decodeOptionalInput(
        map['spotPrice'],
        pulumi.decodeString,
      ),
      userData: pulumi.decodeOptionalInput(
        map['userData'],
        pulumi.decodeString,
      ),
      userDataBase64: pulumi.decodeOptionalInput(
        map['userDataBase64'],
        pulumi.decodeString,
      ),
    );
  }
}
