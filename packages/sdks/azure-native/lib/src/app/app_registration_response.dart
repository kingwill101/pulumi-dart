// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The configuration settings of the app registration for providers that have app ids and app secrets
class const AppRegistrationResponse({
  /// The App ID of the app used for login.
  final pulumi.Input<String?>? appId,

  /// The app setting name that contains the app secret.
  final pulumi.Input<String?>? appSecretSettingName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': ?appId,
      'appSecretSettingName': ?appSecretSettingName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeOptionalInput(map['appId'], pulumi.decodeString),
      appSecretSettingName: pulumi.decodeOptionalInput(
        map['appSecretSettingName'],
        pulumi.decodeString,
      ),
    );
  }
}
