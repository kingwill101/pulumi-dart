// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'method.dart';

/// The authentication client credentials of the custom Open ID Connect provider.
class const OpenIdConnectClientCredentialV1({
  /// The app setting that contains the client secret for the custom Open ID Connect provider.
  final pulumi.Input<String?>? clientSecretSettingName,

  /// The method that should be used to authenticate the user.
  final pulumi.Input<Method?>? method,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientSecretSettingName': ?clientSecretSettingName,
      'method': ?pulumi.Input.mapOptionalInputValue<Method, String>(
        method,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientSecretSettingName: pulumi.decodeOptionalInput(
        map['clientSecretSettingName'],
        pulumi.decodeString,
      ),
      method: pulumi.decodeEnumOptionalInput(map['method'], Method.fromValue),
    );
  }
}
