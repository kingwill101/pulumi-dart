// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LinuxFunctionAppSlotAuthSettingsGithub({
  /// The ID of the GitHub app used for login.
  required final pulumi.Input<String> clientId,

  /// The Client Secret of the GitHub app used for GitHub login. Cannot be specified with `clientSecretSettingName`.
  final pulumi.Input<String?>? clientSecret,

  /// The app setting name that contains the `clientSecret` value used for GitHub login. Cannot be specified with `clientSecret`.
  final pulumi.Input<String?>? clientSecretSettingName,

  /// Specifies a list of OAuth 2.0 scopes that will be requested as part of GitHub login authentication.
  final pulumi.Input<List<String>?>? oauthScopes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': clientId,
      'clientSecret': ?clientSecret,
      'clientSecretSettingName': ?clientSecretSettingName,
      'oauthScopes': ?oauthScopes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      clientSecret: pulumi.decodeOptionalInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      clientSecretSettingName: pulumi.decodeOptionalInput(
        map['clientSecretSettingName'],
        pulumi.decodeString,
      ),
      oauthScopes: pulumi.decodeOptionalInput(
        map['oauthScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
