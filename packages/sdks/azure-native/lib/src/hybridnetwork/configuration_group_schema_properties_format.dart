// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration group schema properties.
class const ConfigurationGroupSchemaPropertiesFormat({
  /// Description of what schema can contain.
  final pulumi.Input<String?>? description,

  /// Name and value pairs that define the configuration value. It can be a well formed escaped JSON string.
  final pulumi.Input<String?>? schemaDefinition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'schemaDefinition': ?schemaDefinition,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      schemaDefinition: pulumi.decodeOptionalInput(
        map['schemaDefinition'],
        pulumi.decodeString,
      ),
    );
  }
}
