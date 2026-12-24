// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WindowsFunctionAppSlotAuthSettingsV2FacebookV2({
  /// The App ID of the Facebook app used for login.
  required final pulumi.Input<String> appId,

  /// The app setting name that contains the `appSecret` value used for Facebook Login.
  ///
  /// &gt; **Note:** A setting with this name must exist in `appSettings` to function correctly.
  required final pulumi.Input<String> appSecretSettingName,

  /// The version of the Facebook API to be used while logging in.
  final pulumi.Input<String?>? graphApiVersion,

  /// The list of scopes that should be requested as part of Facebook Login authentication.
  final pulumi.Input<List<String>?>? loginScopes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': appId,
      'appSecretSettingName': appSecretSettingName,
      'graphApiVersion': ?graphApiVersion,
      'loginScopes': ?loginScopes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeInput(map['appId'], pulumi.decodeString),
      appSecretSettingName: pulumi.decodeInput(
        map['appSecretSettingName'],
        pulumi.decodeString,
      ),
      graphApiVersion: pulumi.decodeOptionalInput(
        map['graphApiVersion'],
        pulumi.decodeString,
      ),
      loginScopes: pulumi.decodeOptionalInput(
        map['loginScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
