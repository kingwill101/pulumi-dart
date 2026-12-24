// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SpotInstanceRequestEphemeralBlockDevice({
  /// Name of the block device to mount on the instance.
  required final pulumi.Input<String> deviceName,

  /// Suppresses the specified device included in the AMI's block device mapping.
  final pulumi.Input<bool?>? noDevice,

  /// [Instance Store Device Name](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/InstanceStorage.html#InstanceStoreDeviceNames) (e.g., `ephemeral0`).
  ///
  /// Each AWS Instance type has a different set of Instance Store block devices available for attachment. AWS [publishes a list](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/InstanceStorage.html#StorageOnInstanceTypes) of which ephemeral devices are available on each type. The devices are always identified by the `virtualName` in the format `ephemeral{0..N}`.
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
