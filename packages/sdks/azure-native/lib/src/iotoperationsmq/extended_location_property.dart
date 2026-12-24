// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ExtendedLocation properties
class const ExtendedLocationProperty({
  /// The name of the extended location.
  required final pulumi.Input<String> name,

  /// Type of ExtendedLocation.
  required final pulumi.Input<dynamic> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], (value) => value),
    );
  }
}
