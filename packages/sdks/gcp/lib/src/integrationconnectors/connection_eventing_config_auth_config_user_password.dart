// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_eventing_config_auth_config_user_password_password.dart';

class const ConnectionEventingConfigAuthConfigUserPassword({
  /// Password for Authentication.
  /// Structure is documented below.
  final pulumi.Input<ConnectionEventingConfigAuthConfigUserPasswordPassword?>?
  password,

  /// Username for Authentication.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'password':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionEventingConfigAuthConfigUserPasswordPassword,
            Map<String, dynamic>
          >(password, (value) => value.toMap()),
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      password: pulumi.decodeOptionalObjectInput(
        map['password'],
        ConnectionEventingConfigAuthConfigUserPasswordPassword.fromMap,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
