// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreGatewayTargetTargetConfigurationMcpLambdaToolSchemaInlinePayloadOutputSchemaPropertyItemsItems({
  /// Description of the array items.
  final pulumi.Input<String?>? description,

  /// JSON-encoded schema definition for array items. Used for complex nested structures. Cannot be used with `propertiesJson`.
  final pulumi.Input<String?>? itemsJson,

  /// JSON-encoded schema definition for object properties. Used for complex nested structures. Cannot be used with `itemsJson`.
  final pulumi.Input<String?>? propertiesJson,

  /// Data type of the array items.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'itemsJson': ?itemsJson,
      'propertiesJson': ?propertiesJson,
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
      propertiesJson: pulumi.decodeOptionalInput(
        map['propertiesJson'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
