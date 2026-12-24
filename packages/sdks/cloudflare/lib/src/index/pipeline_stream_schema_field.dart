// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PipelineStreamSchemaField({
  final pulumi.Input<String?>? metadataKey,
  final pulumi.Input<String?>? name,
  final pulumi.Input<bool?>? required,
  final pulumi.Input<String?>? sqlName,

  /// Available values: "int32", "int64", "float32", "float64", "bool", "string", "binary", "timestamp", "json".
  required final pulumi.Input<String> type,

  /// Available values: "second", "millisecond", "microsecond", "nanosecond".
  final pulumi.Input<String?>? unit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metadataKey': ?metadataKey,
      'name': ?name,
      'required': ?required,
      'sqlName': ?sqlName,
      'type': type,
      'unit': ?unit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metadataKey: pulumi.decodeOptionalInput(
        map['metadataKey'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      required: pulumi.decodeOptionalInput(map['required'], pulumi.decodeBool),
      sqlName: pulumi.decodeOptionalInput(map['sqlName'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      unit: pulumi.decodeOptionalInput(map['unit'], pulumi.decodeString),
    );
  }
}
