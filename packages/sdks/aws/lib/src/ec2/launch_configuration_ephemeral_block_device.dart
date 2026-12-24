// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LaunchConfigurationEphemeralBlockDevice({
  /// The name of the block device to mount on the instance.
  required final pulumi.Input<String> deviceName,

  /// Whether the device in the block device mapping of the AMI is suppressed.
  final pulumi.Input<bool?>? noDevice,

  /// The [Instance Store Device Name](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/InstanceStorage.html#InstanceStoreDeviceNames).
  final pulumi.Input<String?>? virtualName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceName': deviceName,
      'noDevice': ?noDevice,
      'virtualName': ?virtualName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceName: pulumi.decodeInput(map['deviceName'], pulumi.decodeString),
      noDevice: pulumi.decodeOptionalInput(map['noDevice'], pulumi.decodeBool),
      virtualName: pulumi.decodeOptionalInput(
        map['virtualName'],
        pulumi.decodeString,
      ),
    );
  }
}
