// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HubApnsCredential({
  /// The Application Mode which defines which server the APNS Messages should be sent to. Possible values are `Production` and `Sandbox`.
  required final pulumi.Input<String> applicationMode,

  /// The Bundle ID of the iOS/macOS application to send push notifications for, such as `com.org.example`.
  required final pulumi.Input<String> bundleId,

  /// The Apple Push Notifications Service (APNS) Key.
  required final pulumi.Input<String> keyId,

  /// The ID of the team the Token.
  required final pulumi.Input<String> teamId,

  /// The Push Token associated with the Apple Developer Account. This is the contents of the `key` downloaded from [the Apple Developer Portal](https://developer.apple.com/account/ios/authkey/) between the `-----BEGIN PRIVATE KEY-----` and `-----END PRIVATE KEY-----` blocks.
  required final pulumi.Input<String> token,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationMode': applicationMode,
      'bundleId': bundleId,
      'keyId': keyId,
      'teamId': teamId,
      'token': token,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationMode: pulumi.decodeInput(
        map['applicationMode'],
        pulumi.decodeString,
      ),
      bundleId: pulumi.decodeInput(map['bundleId'], pulumi.decodeString),
      keyId: pulumi.decodeInput(map['keyId'], pulumi.decodeString),
      teamId: pulumi.decodeInput(map['teamId'], pulumi.decodeString),
      token: pulumi.decodeInput(map['token'], pulumi.decodeString),
    );
  }
}
