// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAmiBlockDeviceMapping({
  /// Physical name of the device.
  required final pulumi.Input<String> deviceName,

  /// Map containing EBS information, if the device is EBS based. Unlike most object attributes, these are accessed directly (e.g., `ebs.volume_size` or `ebs["volumeSize"]`) rather than accessed through the first element of a list (e.g., `ebs[0].volume_size`). See `ebs` below.
  required final pulumi.Input<Map<String, String>> ebs,

  /// Suppresses the specified device included in the block device mapping of the AMI.
  required final pulumi.Input<String> noDevice,

  /// Virtual device name (for instance stores).
  required final pulumi.Input<String> virtualName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceName': deviceName,
      'ebs': ebs,
      'noDevice': noDevice,
      'virtualName': virtualName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceName: pulumi.decodeInput(map['deviceName'], pulumi.decodeString),
      ebs: pulumi.decodeInput(
        map['ebs'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      noDevice: pulumi.decodeInput(map['noDevice'], pulumi.decodeString),
      virtualName: pulumi.decodeInput(map['virtualName'], pulumi.decodeString),
    );
  }
}
