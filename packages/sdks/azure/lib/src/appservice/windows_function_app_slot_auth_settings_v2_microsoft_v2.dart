// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WindowsFunctionAppSlotAuthSettingsV2MicrosoftV2({
  /// Specifies a list of Allowed Audiences that will be requested as part of Microsoft Sign-In authentication.
  final pulumi.Input<List<String>?>? allowedAudiences,

  /// The OAuth 2.0 client ID that was created for the app used for authentication.
  required final pulumi.Input<String> clientId,

  /// The app setting name containing the OAuth 2.0 client secret that was created for the app used for authentication.
  ///
  /// &gt; **Note:** A setting with this name must exist in `appSettings` to function correctly.
  required final pulumi.Input<String> clientSecretSettingName,

  /// The list of Login scopes that should be requested as part of Microsoft Account authentication.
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
