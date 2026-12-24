// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UserPoolDeviceConfiguration({
  /// Whether a challenge is required on a new device. Only applicable to a new device.
  final pulumi.Input<bool?>? challengeRequiredOnNewDevice,

  /// Whether a device is only remembered on user prompt. `false` equates to "Always" remember, `true` is "User Opt In," and not using a `deviceConfiguration` block is "No."
  final pulumi.Input<bool?>? deviceOnlyRememberedOnUserPrompt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'challengeRequiredOnNewDevice': ?challengeRequiredOnNewDevice,
      'deviceOnlyRememberedOnUserPrompt': ?deviceOnlyRememberedOnUserPrompt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      challengeRequiredOnNewDevice: pulumi.decodeOptionalInput(
        map['challengeRequiredOnNewDevice'],
        pulumi.decodeBool,
      ),
      deviceOnlyRememberedOnUserPrompt: pulumi.decodeOptionalInput(
        map['deviceOnlyRememberedOnUserPrompt'],
        pulumi.decodeBool,
      ),
    );
  }
}
