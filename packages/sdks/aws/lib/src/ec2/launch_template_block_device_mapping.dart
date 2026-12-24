// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'launch_template_block_device_mapping_ebs.dart';

class const LaunchTemplateBlockDeviceMapping({
  /// The name of the device to mount.
  final pulumi.Input<String?>? deviceName,

  /// Configure EBS volume properties.
  final pulumi.Input<LaunchTemplateBlockDeviceMappingEbs?>? ebs,

  /// Suppresses the specified device included in the AMI's block device mapping.
  final pulumi.Input<String?>? noDevice,

  /// The [Instance Store Device
  /// Name](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/InstanceStorage.html#InstanceStoreDeviceNames)
  /// (e.g., `"ephemeral0"`).
  final pulumi.Input<String?>? virtualName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceName': ?deviceName,
      'ebs':
          ?pulumi.Input.mapOptionalInputValue<
            LaunchTemplateBlockDeviceMappingEbs,
            Map<String, dynamic>
          >(ebs, (value) => value.toMap()),
      'noDevice': ?noDevice,
      'virtualName': ?virtualName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceName: pulumi.decodeOptionalInput(
        map['deviceName'],
        pulumi.decodeString,
      ),
      ebs: pulumi.decodeOptionalObjectInput(
        map['ebs'],
        LaunchTemplateBlockDeviceMappingEbs.fromMap,
      ),
      noDevice: pulumi.decodeOptionalInput(
        map['noDevice'],
        pulumi.decodeString,
      ),
      virtualName: pulumi.decodeOptionalInput(
        map['virtualName'],
        pulumi.decodeString,
      ),
    );
  }
}
