// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WindowsFunctionAppSlotAuthSettingsFacebook({
  /// The App ID of the Facebook app used for login.
  required final pulumi.Input<String> appId,

  /// The App Secret of the Facebook app used for Facebook login. Cannot be specified with `appSecretSettingName`.
  final pulumi.Input<String?>? appSecret,

  /// The app setting name that contains the `appSecret` value used for Facebook login. Cannot be specified with `appSecret`.
  final pulumi.Input<String?>? appSecretSettingName,

  /// Specifies a list of OAuth 2.0 scopes to be requested as part of Facebook Login authentication.
  final pulumi.Input<List<String>?>? oauthScopes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': appId,
      'appSecret': ?appSecret,
      'appSecretSettingName': ?appSecretSettingName,
      'oauthScopes': ?oauthScopes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeInput(map['appId'], pulumi.decodeString),
      appSecret: pulumi.decodeOptionalInput(
        map['appSecret'],
        pulumi.decodeString,
      ),
      appSecretSettingName: pulumi.decodeOptionalInput(
        map['appSecretSettingName'],
        pulumi.decodeString,
      ),
      oauthScopes: pulumi.decodeOptionalInput(
        map['oauthScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
