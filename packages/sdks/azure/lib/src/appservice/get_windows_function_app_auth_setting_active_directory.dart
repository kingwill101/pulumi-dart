// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWindowsFunctionAppAuthSettingActiveDirectory({
  /// The list of Allowed Audiences that are be requested as part of Microsoft Sign-In authentication.
  required final pulumi.Input<List<String>> allowedAudiences,

  /// The OAuth 2.0 client ID that was created for the app used for authentication.
  required final pulumi.Input<String> clientId,

  /// The OAuth 2.0 client secret that was created for the app used for authentication.
  required final pulumi.Input<String> clientSecret,

  /// The app setting name containing the OAuth 2.0 client secret that was created for the app used for authentication.
  required final pulumi.Input<String> clientSecretSettingName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedAudiences': allowedAudiences,
      'clientId': clientId,
      'clientSecret': clientSecret,
      'clientSecretSettingName': clientSecretSettingName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedAudiences: pulumi.decodeInput(
        map['allowedAudiences'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      clientSecret: pulumi.decodeInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      clientSecretSettingName: pulumi.decodeInput(
        map['clientSecretSettingName'],
        pulumi.decodeString,
      ),
    );
  }
}
