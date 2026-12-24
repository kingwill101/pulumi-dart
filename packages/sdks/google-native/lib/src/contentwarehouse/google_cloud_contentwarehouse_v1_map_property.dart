// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Map property value. Represents a structured entries of key value pairs, consisting of field names which map to dynamically typed values.
class const GoogleCloudContentwarehouseV1MapProperty({
  /// Unordered map of dynamically typed values.
  final pulumi.Input<Map<String, String>?>? fields,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fields': ?fields};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fields: pulumi.decodeOptionalInput(
        map['fields'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
