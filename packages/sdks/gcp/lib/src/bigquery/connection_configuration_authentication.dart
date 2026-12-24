// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_configuration_authentication_username_password.dart';

class const ConnectionConfigurationAuthentication({
  /// (Output)
  /// Output only. The service account used for authenticating with the connector.
  final pulumi.Input<String?>? serviceAccount,

  /// Username/password authentication configuration.
  /// Structure is documented below.
  final pulumi.Input<ConnectionConfigurationAuthenticationUsernamePassword?>?
  usernamePassword,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'serviceAccount': ?serviceAccount,
      'usernamePassword':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionConfigurationAuthenticationUsernamePassword,
            Map<String, dynamic>
          >(usernamePassword, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serviceAccount: pulumi.decodeOptionalInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      usernamePassword: pulumi.decodeOptionalObjectInput(
        map['usernamePassword'],
        ConnectionConfigurationAuthenticationUsernamePassword.fromMap,
      ),
    );
  }
}
