// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration group schema properties.
class const ConfigurationGroupSchemaPropertiesFormatResponse({
  /// Description of what schema can contain.
  final pulumi.Input<String?>? description,

  /// The provisioning state of the Configuration group schema resource.
  required final pulumi.Input<String> provisioningState,

  /// Name and value pairs that define the configuration value. It can be a well formed escaped JSON string.
  final pulumi.Input<String?>? schemaDefinition,

  /// The configuration group schema version state.
  required final pulumi.Input<String> versionState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'provisioningState': provisioningState,
      'schemaDefinition': ?schemaDefinition,
      'versionState': versionState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      schemaDefinition: pulumi.decodeOptionalInput(
        map['schemaDefinition'],
        pulumi.decodeString,
      ),
      versionState: pulumi.decodeInput(
        map['versionState'],
        pulumi.decodeString,
      ),
    );
  }
}
