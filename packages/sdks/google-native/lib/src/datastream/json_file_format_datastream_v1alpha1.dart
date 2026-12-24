// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'json_file_format_compression_datastream_v1alpha1.dart';
import 'json_file_format_schema_file_format_datastream_v1alpha1.dart';

/// JSON file format configuration.
class const JsonFileFormatDatastreamV1alpha1({
  /// Compression of the loaded JSON file.
  final pulumi.Input<JsonFileFormatCompressionDatastreamV1alpha1?>? compression,

  /// The schema file format along JSON data files.
  final pulumi.Input<JsonFileFormatSchemaFileFormatDatastreamV1alpha1?>?
  schemaFileFormat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compression':
          ?pulumi.Input.mapOptionalInputValue<
            JsonFileFormatCompressionDatastreamV1alpha1,
            String
          >(compression, (value) => value.wireValue),
      'schemaFileFormat':
          ?pulumi.Input.mapOptionalInputValue<
            JsonFileFormatSchemaFileFormatDatastreamV1alpha1,
            String
          >(schemaFileFormat, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compression: pulumi.decodeEnumOptionalInput(
        map['compression'],
        JsonFileFormatCompressionDatastreamV1alpha1.fromValue,
      ),
      schemaFileFormat: pulumi.decodeEnumOptionalInput(
        map['schemaFileFormat'],
        JsonFileFormatSchemaFileFormatDatastreamV1alpha1.fromValue,
      ),
    );
  }
}
