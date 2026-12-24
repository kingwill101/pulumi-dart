// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInstanceEphemeralBlockDevice({
  /// Physical name of the device.
  required final pulumi.Input<String> deviceName,

  /// Whether the specified device included in the device mapping was suppressed or not (Boolean).
  final pulumi.Input<bool?>? noDevice,

  /// Virtual device name.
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
