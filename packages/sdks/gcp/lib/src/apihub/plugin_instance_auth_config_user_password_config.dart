// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'plugin_instance_auth_config_user_password_config_password.dart';

class const PluginInstanceAuthConfigUserPasswordConfig({
  /// Secret provides a reference to entries in Secret Manager.
  /// Structure is documented below.
  required final pulumi.Input<
    PluginInstanceAuthConfigUserPasswordConfigPassword
  >
  password,

  /// Username.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'password':
          pulumi.Input.mapInputValue<
            PluginInstanceAuthConfigUserPasswordConfigPassword,
            Map<String, dynamic>
          >(password, (value) => value.toMap()),
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      password: pulumi.decodeObjectInput(
        map['password'],
        PluginInstanceAuthConfigUserPasswordConfigPassword.fromMap,
      ),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
