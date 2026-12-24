// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWindowsFunctionAppAuthSettingFacebook({
  /// The App ID of the Facebook app used for login.
  required final pulumi.Input<String> appId,

  /// The App Secret of the Facebook app used for Facebook Login.
  required final pulumi.Input<String> appSecret,

  /// The app setting name that contains the `appSecret` value used for Facebook Login.
  required final pulumi.Input<String> appSecretSettingName,

  /// A list of OAuth 2.0 scopes that will be requested as part of Microsoft Account authentication.
  required final pulumi.Input<List<String>> oauthScopes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': appId,
      'appSecret': appSecret,
      'appSecretSettingName': appSecretSettingName,
      'oauthScopes': oauthScopes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeInput(map['appId'], pulumi.decodeString),
      appSecret: pulumi.decodeInput(map['appSecret'], pulumi.decodeString),
      appSecretSettingName: pulumi.decodeInput(
        map['appSecretSettingName'],
        pulumi.decodeString,
      ),
      oauthScopes: pulumi.decodeInput(
        map['oauthScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
