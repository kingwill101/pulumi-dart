// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specify the name and value of custom metadata item.
class const MetadataItemResponse({
  /// Metadata item key name. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? name,

  /// Metadata item value. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], (value) => value),
      value: pulumi.decodeOptionalInput(map['value'], (value) => value),
    );
  }
}
