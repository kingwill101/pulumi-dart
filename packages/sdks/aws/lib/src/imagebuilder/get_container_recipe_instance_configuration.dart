// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_container_recipe_instance_configuration_block_device_mapping.dart';

class const GetContainerRecipeInstanceConfiguration({
  /// Set of objects with block device mappings for the instance configuration.
  required final pulumi.Input<
    List<GetContainerRecipeInstanceConfigurationBlockDeviceMapping>
  >
  blockDeviceMappings,

  /// AMI ID of the base image for container build and test instance.
  required final pulumi.Input<String> image,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blockDeviceMappings':
          pulumi.Input.mapInputValue<
            List<GetContainerRecipeInstanceConfigurationBlockDeviceMapping>,
            List<Map<String, dynamic>>
          >(
            blockDeviceMappings,
            (value) =>
                pulumi.Input.encodeList<
                  GetContainerRecipeInstanceConfigurationBlockDeviceMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'image': image,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blockDeviceMappings: pulumi.decodeInput(
        map['blockDeviceMappings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetContainerRecipeInstanceConfigurationBlockDeviceMapping.fromMap,
        ),
      ),
      image: pulumi.decodeInput(map['image'], pulumi.decodeString),
    );
  }
}
