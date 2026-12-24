// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WindowsFunctionAppSlotAuthSettingsV2GoogleV2({
  /// Specifies a list of Allowed Audiences that should be requested as part of Google Sign-In authentication.
  final pulumi.Input<List<String>?>? allowedAudiences,

  /// The OpenID Connect Client ID for the Google web application.
  required final pulumi.Input<String> clientId,

  /// The app setting name that contains the `clientSecret` value used for Google Login.
  ///
  /// &gt; **Note:** A setting with this name must exist in `appSettings` to function correctly.
  required final pulumi.Input<String> clientSecretSettingName,

  /// The list of OAuth 2.0 scopes that should be requested as part of Google Sign-In authentication.
  final pulumi.Input<List<String>?>? loginScopes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedAudiences': ?allowedAudiences,
      'clientId': clientId,
      'clientSecretSettingName': clientSecretSettingName,
      'loginScopes': ?loginScopes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedAudiences: pulumi.decodeOptionalInput(
        map['allowedAudiences'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      clientSecretSettingName: pulumi.decodeInput(
        map['clientSecretSettingName'],
        pulumi.decodeString,
      ),
      loginScopes: pulumi.decodeOptionalInput(
        map['loginScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
