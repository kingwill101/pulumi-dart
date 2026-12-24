// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Analytical storage specific properties.
class const AnalyticalStorageConfigurationResponse({
  /// Describes the types of schema for analytical storage.
  final pulumi.Input<String?>? schemaType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'schemaType': ?schemaType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      schemaType: pulumi.decodeOptionalInput(
        map['schemaType'],
        pulumi.decodeString,
      ),
    );
  }
}
