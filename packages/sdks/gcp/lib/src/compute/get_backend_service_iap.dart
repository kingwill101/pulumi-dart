// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetBackendServiceIap({
  /// Whether the serving infrastructure will authenticate and authorize all incoming requests.
  required final pulumi.Input<bool> enabled,

  /// OAuth2 Client ID for IAP
  required final pulumi.Input<String> oauth2ClientId,

  /// OAuth2 Client ID for IAP
  required final pulumi.Input<String> oauth2ClientIdWo,

  /// Triggers update of 'oauth2_client_id_wo' write-only. Increment this value when an update to 'oauth2_client_id_wo' is needed. For more info see [updating write-only arguments](https://www.terraform.io/docs/providers/google/guides/using_write_only_arguments.html#updating-write-only-arguments)
  required final pulumi.Input<String> oauth2ClientIdWoVersion,

  /// OAuth2 Client Secret for IAP
  required final pulumi.Input<String> oauth2ClientSecret,

  /// OAuth2 Client Secret SHA-256 for IAP
  required final pulumi.Input<String> oauth2ClientSecretSha256,

  /// OAuth2 Client Secret for IAP
  required final pulumi.Input<String> oauth2ClientSecretWo,

  /// Triggers update of 'oauth2_client_secret_wo' write-only. Increment this value when an update to 'oauth2_client_secret_wo' is needed. For more info see [updating write-only arguments](https://www.terraform.io/docs/providers/google/guides/using_write_only_arguments.html#updating-write-only-arguments)
  required final pulumi.Input<String> oauth2ClientSecretWoVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'oauth2ClientId': oauth2ClientId,
      'oauth2ClientIdWo': oauth2ClientIdWo,
      'oauth2ClientIdWoVersion': oauth2ClientIdWoVersion,
      'oauth2ClientSecret': oauth2ClientSecret,
      'oauth2ClientSecretSha256': oauth2ClientSecretSha256,
      'oauth2ClientSecretWo': oauth2ClientSecretWo,
      'oauth2ClientSecretWoVersion': oauth2ClientSecretWoVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      oauth2ClientId: pulumi.decodeInput(
        map['oauth2ClientId'],
        pulumi.decodeString,
      ),
      oauth2ClientIdWo: pulumi.decodeInput(
        map['oauth2ClientIdWo'],
        pulumi.decodeString,
      ),
      oauth2ClientIdWoVersion: pulumi.decodeInput(
        map['oauth2ClientIdWoVersion'],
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
      oauth2ClientSecretWo: pulumi.decodeInput(
        map['oauth2ClientSecretWo'],
        pulumi.decodeString,
      ),
      oauth2ClientSecretWoVersion: pulumi.decodeInput(
        map['oauth2ClientSecretWoVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
