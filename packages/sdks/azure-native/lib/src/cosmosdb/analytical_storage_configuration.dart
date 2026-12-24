// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Analytical storage specific properties.
class const AnalyticalStorageConfiguration({
  /// Describes the types of schema for analytical storage.
  final pulumi.Input<dynamic>? schemaType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'schemaType': ?schemaType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      schemaType: pulumi.decodeOptionalInput(
        map['schemaType'],
        (value) => value,
      ),
    );
  }
}
