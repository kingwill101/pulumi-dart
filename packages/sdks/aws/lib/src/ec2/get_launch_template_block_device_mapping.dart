// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_launch_template_block_device_mapping_eb.dart';

class const GetLaunchTemplateBlockDeviceMapping({
  required final pulumi.Input<String> deviceName,
  required final pulumi.Input<List<GetLaunchTemplateBlockDeviceMappingEb>> ebs,
  required final pulumi.Input<String> noDevice,
  required final pulumi.Input<String> virtualName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceName': deviceName,
      'ebs':
          pulumi.Input.mapInputValue<
            List<GetLaunchTemplateBlockDeviceMappingEb>,
            List<Map<String, dynamic>>
          >(
            ebs,
            (value) =>
                pulumi.Input.encodeList<
                  GetLaunchTemplateBlockDeviceMappingEb,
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
          GetLaunchTemplateBlockDeviceMappingEb.fromMap,
        ),
      ),
      noDevice: pulumi.decodeInput(map['noDevice'], pulumi.decodeString),
      virtualName: pulumi.decodeInput(map['virtualName'], pulumi.decodeString),
    );
  }
}
