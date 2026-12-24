// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secure_string.dart';

/// The custom setup of running cmdkey commands.
class const CmdkeySetup({
  /// The password of data source access.
  required final pulumi.Input<SecureString> password,

  /// The server name of data source access.
  required final pulumi.Input<dynamic> targetName,

  /// The type of custom setup.
  /// Expected value is 'CmdkeySetup'.
  required final pulumi.Input<String> type,

  /// The user name of data source access.
  required final pulumi.Input<dynamic> userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'password':
          pulumi.Input.mapInputValue<SecureString, Map<String, dynamic>>(
            password,
            (value) => value.toMap(),
          ),
      'targetName': targetName,
      'type': type,
      'userName': userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      password: pulumi.decodeObjectInput(map['password'], SecureString.fromMap),
      targetName: pulumi.decodeInput(map['targetName'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userName: pulumi.decodeInput(map['userName'], (value) => value),
    );
  }
}
