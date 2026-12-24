// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The local administrator login properties.
class const AdministratorProperties({
  /// The administrator password.
  final pulumi.Input<String?>? password,

  /// The administrator user name.
  final pulumi.Input<String?>? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'password': ?password, 'userName': ?userName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      userName: pulumi.decodeOptionalInput(
        map['userName'],
        pulumi.decodeString,
      ),
    );
  }
}
