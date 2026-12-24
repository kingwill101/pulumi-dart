// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SettingsAccessSettingsWorkforceIdentitySettingsOauth2({
  /// The OAuth 2.0 client ID registered in the workforce identity
  /// federation OAuth 2.0 Server.
  final pulumi.Input<String?>? clientId,

  /// Input only. The OAuth 2.0 client secret created while registering
  /// the client ID.
  final pulumi.Input<String?>? clientSecret,

  /// Output only. SHA256 hash value for the client secret. This field
  /// is returned by IAP when the settings are retrieved.
  final pulumi.Input<String?>? clientSecretSha256,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'clientSecretSha256': ?clientSecretSha256,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      clientSecret: pulumi.decodeOptionalInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      clientSecretSha256: pulumi.decodeOptionalInput(
        map['clientSecretSha256'],
        pulumi.decodeString,
      ),
    );
  }
}
