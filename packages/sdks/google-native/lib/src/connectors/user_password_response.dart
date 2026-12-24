// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secret_response.dart';

/// Parameters to support Username and Password Authentication.
class const UserPasswordResponse({
  /// Secret version reference containing the password.
  required final pulumi.Input<SecretResponse> password,

  /// Username.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'password':
          pulumi.Input.mapInputValue<SecretResponse, Map<String, dynamic>>(
            password,
            (value) => value.toMap(),
          ),
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      password: pulumi.decodeObjectInput(
        map['password'],
        SecretResponse.fromMap,
      ),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
