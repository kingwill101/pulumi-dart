// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_extract_source_model.dart';
import 'job_extract_source_table.dart';

class const JobExtract({
  /// The compression type to use for exported files. Possible values include GZIP, DEFLATE, SNAPPY, and NONE.
  /// The default value is NONE. DEFLATE and SNAPPY are only supported for Avro.
  final pulumi.Input<String?>? compression,

  /// The exported file format. Possible values include CSV, NEWLINE_DELIMITED_JSON and AVRO for tables and SAVED_MODEL for models.
  /// The default value for tables is CSV. Tables with nested or repeated fields cannot be exported as CSV.
  /// The default value for models is SAVED_MODEL.
  final pulumi.Input<String?>? destinationFormat,

  /// A list of fully-qualified Google Cloud Storage URIs where the extracted table should be written.
  required final pulumi.Input<List<String>> destinationUris,

  /// When extracting data in CSV format, this defines the delimiter to use between fields in the exported data.
  /// Default is ','
  final pulumi.Input<String?>? fieldDelimiter,

  /// Whether to print out a header row in the results. Default is true.
  final pulumi.Input<bool?>? printHeader,

  /// A reference to the model being exported.
  /// Structure is documented below.
  final pulumi.Input<JobExtractSourceModel?>? sourceModel,

  /// A reference to the table being exported.
  /// Structure is documented below.
  final pulumi.Input<JobExtractSourceTable?>? sourceTable,

  /// Whether to use logical types when extracting to AVRO format.
  final pulumi.Input<bool?>? useAvroLogicalTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compression': ?compression,
      'destinationFormat': ?destinationFormat,
      'destinationUris': destinationUris,
      'fieldDelimiter': ?fieldDelimiter,
      'printHeader': ?printHeader,
      'sourceModel':
          ?pulumi.Input.mapOptionalInputValue<
            JobExtractSourceModel,
            Map<String, dynamic>
          >(sourceModel, (value) => value.toMap()),
      'sourceTable':
          ?pulumi.Input.mapOptionalInputValue<
            JobExtractSourceTable,
            Map<String, dynamic>
          >(sourceTable, (value) => value.toMap()),
      'useAvroLogicalTypes': ?useAvroLogicalTypes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compression: pulumi.decodeOptionalInput(
        map['compression'],
        pulumi.decodeString,
      ),
      destinationFormat: pulumi.decodeOptionalInput(
        map['destinationFormat'],
        pulumi.decodeString,
      ),
      destinationUris: pulumi.decodeInput(
        map['destinationUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      fieldDelimiter: pulumi.decodeOptionalInput(
        map['fieldDelimiter'],
        pulumi.decodeString,
      ),
      printHeader: pulumi.decodeOptionalInput(
        map['printHeader'],
        pulumi.decodeBool,
      ),
      sourceModel: pulumi.decodeOptionalObjectInput(
        map['sourceModel'],
        JobExtractSourceModel.fromMap,
      ),
      sourceTable: pulumi.decodeOptionalObjectInput(
        map['sourceTable'],
        JobExtractSourceTable.fromMap,
      ),
      useAvroLogicalTypes: pulumi.decodeOptionalInput(
        map['useAvroLogicalTypes'],
        pulumi.decodeBool,
      ),
    );
  }
}
