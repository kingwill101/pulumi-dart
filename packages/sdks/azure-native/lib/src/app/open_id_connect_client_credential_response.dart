// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The authentication client credentials of the custom Open ID Connect provider.
class const OpenIdConnectClientCredentialResponse({
  /// The app setting that contains the client secret for the custom Open ID Connect provider.
  final pulumi.Input<String?>? clientSecretSettingName,

  /// The method that should be used to authenticate the user.
  final pulumi.Input<String?>? method,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientSecretSettingName': ?clientSecretSettingName,
      'method': ?method,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientSecretSettingName: pulumi.decodeOptionalInput(
        map['clientSecretSettingName'],
        pulumi.decodeString,
      ),
      method: pulumi.decodeOptionalInput(map['method'], pulumi.decodeString),
    );
  }
}
