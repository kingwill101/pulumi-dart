// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRegionBackendServiceIap({
  /// Whether the serving infrastructure will authenticate and authorize all incoming requests.
  required final pulumi.Input<bool> enabled,

  /// OAuth2 Client ID for IAP
  required final pulumi.Input<String> oauth2ClientId,

  /// OAuth2 Client Secret for IAP
  required final pulumi.Input<String> oauth2ClientSecret,

  /// OAuth2 Client Secret SHA-256 for IAP
  required final pulumi.Input<String> oauth2ClientSecretSha256,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'oauth2ClientId': oauth2ClientId,
      'oauth2ClientSecret': oauth2ClientSecret,
      'oauth2ClientSecretSha256': oauth2ClientSecretSha256,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      oauth2ClientId: pulumi.decodeInput(
        map['oauth2ClientId'],
        pulumi.decodeString,
      ),
      oauth2ClientSecret: pulumi.decodeInput(
        map['oauth2ClientSecret'],
        pulumi.decodeString,
      ),
      oauth2ClientSecretSha256: pulumi.decodeInput(
        map['oauth2ClientSecretSha256'],
        pulumi.decodeString,
      ),
    );
  }
}
