// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_container_recipe_instance_configuration_block_device_mapping_eb.dart';

class const GetContainerRecipeInstanceConfigurationBlockDeviceMapping({
  /// Name of the device. For example, `/dev/sda` or `/dev/xvdb`.
  required final pulumi.Input<String> deviceName,

  /// Single list of object with Elastic Block Storage (EBS) block device mapping settings.
  required final pulumi.Input<
    List<GetContainerRecipeInstanceConfigurationBlockDeviceMappingEb>
  >
  ebs,

  /// Whether to remove a mapping from the parent image.
  required final pulumi.Input<String> noDevice,

  /// Virtual device name. For example, `ephemeral0`. Instance store volumes are numbered starting from 0.
  required final pulumi.Input<String> virtualName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceName': deviceName,
      'ebs':
          pulumi.Input.mapInputValue<
            List<GetContainerRecipeInstanceConfigurationBlockDeviceMappingEb>,
            List<Map<String, dynamic>>
          >(
            ebs,
            (value) =>
                pulumi.Input.encodeList<
                  GetContainerRecipeInstanceConfigurationBlockDeviceMappingEb,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'noDevice': noDevice,
      'virtualName': virtualName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceName: pulumi.decodeInput(map['deviceName'], pulumi.decodeString),
      ebs: pulumi.decodeInput(
        map['ebs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetContainerRecipeInstanceConfigurationBlockDeviceMappingEb.fromMap,
        ),
      ),
      noDevice: pulumi.decodeInput(map['noDevice'], pulumi.decodeString),
      virtualName: pulumi.decodeInput(map['virtualName'], pulumi.decodeString),
    );
  }
}
