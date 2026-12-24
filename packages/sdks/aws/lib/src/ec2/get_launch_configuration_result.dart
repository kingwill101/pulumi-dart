// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_launch_configuration_ebs_block_device.dart';
import 'get_launch_configuration_ephemeral_block_device.dart';
import 'get_launch_configuration_metadata_option.dart';
import 'get_launch_configuration_root_block_device.dart';

/// Result data returned by getLaunchConfiguration.
class const GetLaunchConfigurationResult({
  /// ARN of the launch configuration.
  final String? arn,

  /// Whether a Public IP address is associated with the instance.
  final bool? associatePublicIpAddress,

  /// EBS Block Devices attached to the instance.
  final List<GetLaunchConfigurationEbsBlockDevice>? ebsBlockDevices,

  /// Whether the launched EC2 instance will be EBS-optimized.
  final bool? ebsOptimized,

  /// Whether Detailed Monitoring is Enabled.
  final bool? enableMonitoring,

  /// The Ephemeral volumes on the instance.
  final List<GetLaunchConfigurationEphemeralBlockDevice>? ephemeralBlockDevices,

  /// The IAM Instance Profile to associate with launched instances.
  final String? iamInstanceProfile,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// EC2 Image ID of the instance.
  final String? imageId,

  /// Instance Type of the instance to launch.
  final String? instanceType,

  /// Key Name that should be used for the instance.
  final String? keyName,

  /// Metadata options for the instance.
  final List<GetLaunchConfigurationMetadataOption>? metadataOptions,

  /// Name of the launch configuration.
  final String? name,

  /// Tenancy of the instance.
  final String? placementTenancy,
  final String? region,

  /// Root Block Device of the instance.
  final List<GetLaunchConfigurationRootBlockDevice>? rootBlockDevices,

  /// List of associated Security Group IDs.
  final List<String>? securityGroups,

  /// Price to use for reserving Spot instances.
  final String? spotPrice,

  /// User Data of the instance.
  final String? userData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'associatePublicIpAddress': ?associatePublicIpAddress,
      'ebsBlockDevices': ?switch (ebsBlockDevices) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLaunchConfigurationEbsBlockDevice,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'ebsOptimized': ?ebsOptimized,
      'enableMonitoring': ?enableMonitoring,
      'ephemeralBlockDevices': ?switch (ephemeralBlockDevices) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLaunchConfigurationEphemeralBlockDevice,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'iamInstanceProfile': ?iamInstanceProfile,
      'id': ?id,
      'imageId': ?imageId,
      'instanceType': ?instanceType,
      'keyName': ?keyName,
      'metadataOptions': ?switch (metadataOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLaunchConfigurationMetadataOption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'placementTenancy': ?placementTenancy,
      'region': ?region,
      'rootBlockDevices': ?switch (rootBlockDevices) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLaunchConfigurationRootBlockDevice,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'securityGroups': ?securityGroups,
      'spotPrice': ?spotPrice,
      'userData': ?userData,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      associatePublicIpAddress: pulumi.decodeOptional(
        map['associatePublicIpAddress'],
        pulumi.decodeBool,
      ),
      ebsBlockDevices: pulumi.decodeOptional(
        map['ebsBlockDevices'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLaunchConfigurationEbsBlockDevice.fromMap,
        ),
      ),
      ebsOptimized: pulumi.decodeOptional(
        map['ebsOptimized'],
        pulumi.decodeBool,
      ),
      enableMonitoring: pulumi.decodeOptional(
        map['enableMonitoring'],
        pulumi.decodeBool,
      ),
      ephemeralBlockDevices: pulumi.decodeOptional(
        map['ephemeralBlockDevices'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLaunchConfigurationEphemeralBlockDevice.fromMap,
        ),
      ),
      iamInstanceProfile: pulumi.decodeOptional(
        map['iamInstanceProfile'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      imageId: pulumi.decodeOptional(map['imageId'], pulumi.decodeString),
      instanceType: pulumi.decodeOptional(
        map['instanceType'],
        pulumi.decodeString,
      ),
      keyName: pulumi.decodeOptional(map['keyName'], pulumi.decodeString),
      metadataOptions: pulumi.decodeOptional(
        map['metadataOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLaunchConfigurationMetadataOption.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      placementTenancy: pulumi.decodeOptional(
        map['placementTenancy'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      rootBlockDevices: pulumi.decodeOptional(
        map['rootBlockDevices'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLaunchConfigurationRootBlockDevice.fromMap,
        ),
      ),
      securityGroups: pulumi.decodeOptional(
        map['securityGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      spotPrice: pulumi.decodeOptional(map['spotPrice'], pulumi.decodeString),
      userData: pulumi.decodeOptional(map['userData'], pulumi.decodeString),
    );
  }
}
