// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Username and password for basic login authentication.
class const BasicLoginInformation({
  /// Login password.
  final pulumi.Input<String?>? password,

  /// Login username.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'password': ?password, 'username': ?username};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
