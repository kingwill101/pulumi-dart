// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BackendServiceIap({
  /// Whether the serving infrastructure will authenticate and authorize all incoming requests.
  required final pulumi.Input<bool> enabled,

  /// OAuth2 Client ID for IAP
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? oauth2ClientId,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// (Optional, Write-Only)
  /// OAuth2 Client ID for IAP
  /// **Note**: This property is write-only and will not be read from the API.
  ///
  /// &gt; **Note:** One of `oauth2ClientId` or `oauth2ClientIdWo` can only be set.
  final pulumi.Input<String?>? oauth2ClientIdWo,

  /// Triggers update of `oauth2ClientIdWo` write-only. Increment this value when an update to `oauth2ClientIdWo` is needed. For more info see [updating write-only arguments](https://www.terraform.io/docs/providers/google/guides/using_write_only_arguments.html#updating-write-only-arguments)
  final pulumi.Input<String?>? oauth2ClientIdWoVersion,

  /// OAuth2 Client Secret for IAP
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? oauth2ClientSecret,

  /// (Output)
  /// OAuth2 Client Secret SHA-256 for IAP
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? oauth2ClientSecretSha256,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// (Optional, Write-Only)
  /// OAuth2 Client Secret for IAP
  /// **Note**: This property is write-only and will not be read from the API.
  ///
  /// &gt; **Note:** One of `oauth2ClientSecret` or `oauth2ClientSecretWo` can only be set.
  final pulumi.Input<String?>? oauth2ClientSecretWo,

  /// Triggers update of `oauth2ClientSecretWo` write-only. Increment this value when an update to `oauth2ClientSecretWo` is needed. For more info see [updating write-only arguments](https://www.terraform.io/docs/providers/google/guides/using_write_only_arguments.html#updating-write-only-arguments)
  final pulumi.Input<String?>? oauth2ClientSecretWoVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'oauth2ClientId': ?oauth2ClientId,
      'oauth2ClientIdWo': ?oauth2ClientIdWo,
      'oauth2ClientIdWoVersion': ?oauth2ClientIdWoVersion,
      'oauth2ClientSecret': ?oauth2ClientSecret,
      'oauth2ClientSecretSha256': ?oauth2ClientSecretSha256,
      'oauth2ClientSecretWo': ?oauth2ClientSecretWo,
      'oauth2ClientSecretWoVersion': ?oauth2ClientSecretWoVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      oauth2ClientId: pulumi.decodeOptionalInput(
        map['oauth2ClientId'],
        pulumi.decodeString,
      ),
      oauth2ClientIdWo: pulumi.decodeOptionalInput(
        map['oauth2ClientIdWo'],
        pulumi.decodeString,
      ),
      oauth2ClientIdWoVersion: pulumi.decodeOptionalInput(
        map['oauth2ClientIdWoVersion'],
        pulumi.decodeString,
      ),
      oauth2ClientSecret: pulumi.decodeOptionalInput(
        map['oauth2ClientSecret'],
        pulumi.decodeString,
      ),
      oauth2ClientSecretSha256: pulumi.decodeOptionalInput(
        map['oauth2ClientSecretSha256'],
        pulumi.decodeString,
      ),
      oauth2ClientSecretWo: pulumi.decodeOptionalInput(
        map['oauth2ClientSecretWo'],
        pulumi.decodeString,
      ),
      oauth2ClientSecretWoVersion: pulumi.decodeOptionalInput(
        map['oauth2ClientSecretWoVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
