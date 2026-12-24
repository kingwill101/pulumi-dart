// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPipelineStreamsResultSchemaField({
  required final pulumi.Input<String> metadataKey,
  required final pulumi.Input<String> name,
  required final pulumi.Input<bool> required,
  required final pulumi.Input<String> sqlName,

  /// Available values: "int32", "int64", "float32", "float64", "bool", "string", "binary", "timestamp", "json".
  required final pulumi.Input<String> type,

  /// Available values: "second", "millisecond", "microsecond", "nanosecond".
  required final pulumi.Input<String> unit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metadataKey': metadataKey,
      'name': name,
      'required': required,
      'sqlName': sqlName,
      'type': type,
      'unit': unit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metadataKey: pulumi.decodeInput(map['metadataKey'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      required: pulumi.decodeInput(map['required'], pulumi.decodeBool),
      sqlName: pulumi.decodeInput(map['sqlName'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      unit: pulumi.decodeInput(map['unit'], pulumi.decodeString),
    );
  }
}
