// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FunctionAppSlotAuthSettingsFacebook({
  /// The App ID of the Facebook app used for login
  required final pulumi.Input<String> appId,

  /// The App Secret of the Facebook app used for Facebook login.
  required final pulumi.Input<String> appSecret,

  /// The OAuth 2.0 scopes that will be requested as part of Facebook login authentication. &lt;https://developers.facebook.com/docs/facebook-login&gt;
  final pulumi.Input<List<String>?>? oauthScopes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': appId,
      'appSecret': appSecret,
      'oauthScopes': ?oauthScopes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeInput(map['appId'], pulumi.decodeString),
      appSecret: pulumi.decodeInput(map['appSecret'], pulumi.decodeString),
      oauthScopes: pulumi.decodeOptionalInput(
        map['oauthScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
