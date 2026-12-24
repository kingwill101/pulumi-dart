// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AmiEphemeralBlockDevice({
  /// Path at which the device is exposed to created instances.
  required final pulumi.Input<String> deviceName,

  /// Name for the ephemeral device, of the form "ephemeralN" where
  /// *N* is a volume number starting from zero.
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
