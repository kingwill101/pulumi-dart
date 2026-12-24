// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'client_credential_method.dart';

/// The authentication client credentials of the custom Open ID Connect provider.
class const OpenIdConnectClientCredential({
  /// The app setting that contains the client secret for the custom Open ID Connect provider.
  final pulumi.Input<String?>? clientSecretSettingName,

  /// The method that should be used to authenticate the user.
  final pulumi.Input<ClientCredentialMethod?>? method,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientSecretSettingName': ?clientSecretSettingName,
      'method':
          ?pulumi.Input.mapOptionalInputValue<ClientCredentialMethod, String>(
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
      method: pulumi.decodeEnumOptionalInput(
        map['method'],
        ClientCredentialMethod.fromValue,
      ),
    );
  }
}
