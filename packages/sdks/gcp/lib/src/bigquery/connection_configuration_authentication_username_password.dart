// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_configuration_authentication_username_password_password.dart';

class const ConnectionConfigurationAuthenticationUsernamePassword({
  /// Password configuration for the connector.
  /// Structure is documented below.
  required final pulumi.Input<
    ConnectionConfigurationAuthenticationUsernamePasswordPassword
  >
  password,

  /// Username for the connector.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'password':
          pulumi.Input.mapInputValue<
            ConnectionConfigurationAuthenticationUsernamePasswordPassword,
            Map<String, dynamic>
          >(password, (value) => value.toMap()),
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      password: pulumi.decodeObjectInput(
        map['password'],
        ConnectionConfigurationAuthenticationUsernamePasswordPassword.fromMap,
      ),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
