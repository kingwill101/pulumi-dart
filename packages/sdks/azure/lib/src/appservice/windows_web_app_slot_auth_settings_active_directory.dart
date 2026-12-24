// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WindowsWebAppSlotAuthSettingsActiveDirectory({
  /// Specifies a list of Allowed audience values to consider when validating JWTs issued by Azure Active Directory.
  ///
  /// &gt; **Note:** The `clientId` value is always considered an allowed audience, so should not be included.
  final pulumi.Input<List<String>?>? allowedAudiences,

  /// The ID of the Client to use to authenticate with Azure Active Directory.
  required final pulumi.Input<String> clientId,

  /// The Client Secret for the Client ID. Cannot be used with `clientSecretSettingName`.
  final pulumi.Input<String?>? clientSecret,

  /// The App Setting name that contains the client secret of the Client. Cannot be used with `clientSecret`.
  final pulumi.Input<String?>? clientSecretSettingName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedAudiences': ?allowedAudiences,
      'clientId': clientId,
      'clientSecret': ?clientSecret,
      'clientSecretSettingName': ?clientSecretSettingName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedAudiences: pulumi.decodeOptionalInput(
        map['allowedAudiences'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      clientSecret: pulumi.decodeOptionalInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      clientSecretSettingName: pulumi.decodeOptionalInput(
        map['clientSecretSettingName'],
        pulumi.decodeString,
      ),
    );
  }
}
