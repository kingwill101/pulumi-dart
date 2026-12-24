// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Storage setting
class const StorageSetting({
  /// Gets or sets the type of the datastore.
  final pulumi.Input<dynamic>? datastoreType,

  /// Gets or sets the type.
  final pulumi.Input<dynamic>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'datastoreType': ?datastoreType, 'type': ?type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datastoreType: pulumi.decodeOptionalInput(
        map['datastoreType'],
        (value) => value,
      ),
      type: pulumi.decodeOptionalInput(map['type'], (value) => value),
    );
  }
}
