// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secret.dart';

/// Parameters to support Username and Password Authentication.
class const UserPassword({
  /// Secret version reference containing the password.
  final pulumi.Input<Secret?>? password,

  /// Username.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'password':
          ?pulumi.Input.mapOptionalInputValue<Secret, Map<String, dynamic>>(
            password,
            (value) => value.toMap(),
          ),
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      password: pulumi.decodeOptionalObjectInput(
        map['password'],
        Secret.fromMap,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
