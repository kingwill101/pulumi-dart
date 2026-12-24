// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WindowsFunctionAppSlotAuthSettingsV2AppleV2({
  /// The OpenID Connect Client ID for the Apple web application.
  required final pulumi.Input<String> clientId,

  /// The app setting name that contains the `clientSecret` value used for Apple Login.
  ///
  /// &gt; **Note:** A setting with this name must exist in `appSettings` to function correctly.
  required final pulumi.Input<String> clientSecretSettingName,

  /// A list of Login Scopes provided by this Authentication Provider.
  ///
  /// &gt; **Note:** This is configured on the Authentication Provider side and is Read Only here.
  final pulumi.Input<List<String>?>? loginScopes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': clientId,
      'clientSecretSettingName': clientSecretSettingName,
      'loginScopes': ?loginScopes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
