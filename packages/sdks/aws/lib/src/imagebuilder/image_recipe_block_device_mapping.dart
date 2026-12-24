// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_recipe_block_device_mapping_ebs.dart';

class const ImageRecipeBlockDeviceMapping({
  /// Name of the device. For example, `/dev/sda` or `/dev/xvdb`.
  final pulumi.Input<String?>? deviceName,

  /// Configuration block with Elastic Block Storage (EBS) block device mapping settings. Detailed below.
  final pulumi.Input<ImageRecipeBlockDeviceMappingEbs?>? ebs,

  /// Set to `true` to remove a mapping from the parent image.
  final pulumi.Input<bool?>? noDevice,

  /// Virtual device name. For example, `ephemeral0`. Instance store volumes are numbered starting from 0.
  final pulumi.Input<String?>? virtualName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceName': ?deviceName,
      'ebs':
          ?pulumi.Input.mapOptionalInputValue<
            ImageRecipeBlockDeviceMappingEbs,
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
        ImageRecipeBlockDeviceMappingEbs.fromMap,
      ),
      noDevice: pulumi.decodeOptionalInput(map['noDevice'], pulumi.decodeBool),
      virtualName: pulumi.decodeOptionalInput(
        map['virtualName'],
        pulumi.decodeString,
      ),
    );
  }
}
