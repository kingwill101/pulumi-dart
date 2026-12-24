// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetUserPoolDeviceConfiguration({
  /// - Whether a challenge is required on new devices.
  required final pulumi.Input<bool> challengeRequiredOnNewDevice,

  /// - Whether devices are only remembered if the user prompts it.
  required final pulumi.Input<bool> deviceOnlyRememberedOnUserPrompt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'challengeRequiredOnNewDevice': challengeRequiredOnNewDevice,
      'deviceOnlyRememberedOnUserPrompt': deviceOnlyRememberedOnUserPrompt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      challengeRequiredOnNewDevice: pulumi.decodeInput(
        map['challengeRequiredOnNewDevice'],
        pulumi.decodeBool,
      ),
      deviceOnlyRememberedOnUserPrompt: pulumi.decodeInput(
        map['deviceOnlyRememberedOnUserPrompt'],
        pulumi.decodeBool,
      ),
    );
  }
}
