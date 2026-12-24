// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLaunchConfigurationEphemeralBlockDevice({
  /// Name of the device.
  required final pulumi.Input<String> deviceName,

  /// Virtual Name of the device.
  required final pulumi.Input<String> virtualName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceName': deviceName,
      'virtualName': virtualName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceName: pulumi.decodeInput(map['deviceName'], pulumi.decodeString),
      virtualName: pulumi.decodeInput(map['virtualName'], pulumi.decodeString),
    );
  }
}
