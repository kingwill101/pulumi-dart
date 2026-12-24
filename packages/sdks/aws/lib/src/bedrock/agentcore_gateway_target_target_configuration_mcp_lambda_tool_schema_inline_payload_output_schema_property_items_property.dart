// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreGatewayTargetTargetConfigurationMcpLambdaToolSchemaInlinePayloadOutputSchemaPropertyItemsProperty({
  /// Description of the property.
  final pulumi.Input<String?>? description,

  /// JSON-encoded schema definition for array items. Used for complex nested structures. Cannot be used with `propertiesJson`.
  final pulumi.Input<String?>? itemsJson,

  /// Name of the property.
  required final pulumi.Input<String> name,

  /// JSON-encoded schema definition for object properties. Used for complex nested structures. Cannot be used with `itemsJson`.
  final pulumi.Input<String?>? propertiesJson,

  /// Whether to mark this property as required. Defaults to `false`.
  final pulumi.Input<bool?>? required,

  /// Data type of the property.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'itemsJson': ?itemsJson,
      'name': name,
      'propertiesJson': ?propertiesJson,
      'required': ?required,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      itemsJson: pulumi.decodeOptionalInput(
        map['itemsJson'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      propertiesJson: pulumi.decodeOptionalInput(
        map['propertiesJson'],
        pulumi.decodeString,
      ),
      required: pulumi.decodeOptionalInput(map['required'], pulumi.decodeBool),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
