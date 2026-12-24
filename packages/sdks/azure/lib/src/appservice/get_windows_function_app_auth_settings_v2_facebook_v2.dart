// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWindowsFunctionAppAuthSettingsV2FacebookV2({
  /// The App ID of the Facebook app used for login.
  required final pulumi.Input<String> appId,

  /// The app setting name that contains the `appSecret` value used for Facebook Login.
  required final pulumi.Input<String> appSecretSettingName,

  /// The version of the Facebook API to be used while logging in.
  required final pulumi.Input<String> graphApiVersion,

  /// The list of Login scopes that are requested as part of Microsoft Account authentication.
  required final pulumi.Input<List<String>> loginScopes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': appId,
      'appSecretSettingName': appSecretSettingName,
      'graphApiVersion': graphApiVersion,
      'loginScopes': loginScopes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeInput(map['appId'], pulumi.decodeString),
      appSecretSettingName: pulumi.decodeInput(
        map['appSecretSettingName'],
        pulumi.decodeString,
      ),
      graphApiVersion: pulumi.decodeInput(
        map['graphApiVersion'],
        pulumi.decodeString,
      ),
      loginScopes: pulumi.decodeInput(
        map['loginScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
