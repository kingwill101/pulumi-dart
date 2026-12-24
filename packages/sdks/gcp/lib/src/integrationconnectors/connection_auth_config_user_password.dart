// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_auth_config_user_password_password.dart';

class const ConnectionAuthConfigUserPassword({
  /// Password for Authentication.
  /// Structure is documented below.
  final pulumi.Input<ConnectionAuthConfigUserPasswordPassword?>? password,

  /// Username for Authentication.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'password':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionAuthConfigUserPasswordPassword,
            Map<String, dynamic>
          >(password, (value) => value.toMap()),
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      password: pulumi.decodeOptionalObjectInput(
        map['password'],
        ConnectionAuthConfigUserPasswordPassword.fromMap,
      ),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
