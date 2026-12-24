// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The password that will be used for authenticating the token of a container registry.
class const TokenPassword({
  /// The creation datetime of the password.
  final pulumi.Input<String?>? creationTime,

  /// The expiry datetime of the password.
  final pulumi.Input<String?>? expiry,

  /// The password name "password1" or "password2"
  final pulumi.Input<dynamic>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationTime': ?creationTime,
      'expiry': ?expiry,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creationTime: pulumi.decodeOptionalInput(
        map['creationTime'],
        pulumi.decodeString,
      ),
      expiry: pulumi.decodeOptionalInput(map['expiry'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], (value) => value),
    );
  }
}
