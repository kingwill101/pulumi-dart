// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A property of an index.
class const GoogleDatastoreAdminV1IndexedPropertyResponse({
  /// The indexed property's direction. Must not be DIRECTION_UNSPECIFIED.
  required final pulumi.Input<String> direction,

  /// The property name to index.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'direction': direction, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      direction: pulumi.decodeInput(map['direction'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
