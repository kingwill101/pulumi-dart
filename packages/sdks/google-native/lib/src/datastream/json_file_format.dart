// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'json_file_format_compression.dart';
import 'json_file_format_schema_file_format.dart';

/// JSON file format configuration.
class const JsonFileFormat({
  /// Compression of the loaded JSON file.
  final pulumi.Input<JsonFileFormatCompression?>? compression,

  /// The schema file format along JSON data files.
  final pulumi.Input<JsonFileFormatSchemaFileFormat?>? schemaFileFormat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compression':
          ?pulumi.Input.mapOptionalInputValue<
            JsonFileFormatCompression,
            String
          >(compression, (value) => value.wireValue),
      'schemaFileFormat':
          ?pulumi.Input.mapOptionalInputValue<
            JsonFileFormatSchemaFileFormat,
            String
          >(schemaFileFormat, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compression: pulumi.decodeEnumOptionalInput(
        map['compression'],
        JsonFileFormatCompression.fromValue,
      ),
      schemaFileFormat: pulumi.decodeEnumOptionalInput(
        map['schemaFileFormat'],
        JsonFileFormatSchemaFileFormat.fromValue,
      ),
    );
  }
}
