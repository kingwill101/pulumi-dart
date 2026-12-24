// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DocumentAiWarehouseDocumentSchemaPropertyDefinitionPropertyTypeOptionsPropertyDefinitionSchemaSource({
  /// The schema name in the source.
  final pulumi.Input<String?>? name,

  /// The Doc AI processor type name.
  final pulumi.Input<String?>? processorType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'processorType': ?processorType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      processorType: pulumi.decodeOptionalInput(
        map['processorType'],
        pulumi.decodeString,
      ),
    );
  }
}
