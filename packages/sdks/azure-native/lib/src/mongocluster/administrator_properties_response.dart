// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The local administrator login properties.
class const AdministratorPropertiesResponse({
  /// The administrator user name.
  final pulumi.Input<String?>? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'userName': ?userName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      userName: pulumi.decodeOptionalInput(
        map['userName'],
        pulumi.decodeString,
      ),
    );
  }
}
