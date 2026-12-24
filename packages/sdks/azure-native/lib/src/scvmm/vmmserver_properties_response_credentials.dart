// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Credentials to connect to VMMServer.
class const VMMServerPropertiesResponseCredentials({
  /// Username to use to connect to VMMServer.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'username': ?username};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
