// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'model_reference.dart';
import 'table_reference.dart';

class const JobConfigurationExtract({
  /// [Optional] The compression type to use for exported files. Possible values include GZIP, DEFLATE, SNAPPY, and NONE. The default value is NONE. DEFLATE and SNAPPY are only supported for Avro. Not applicable when extracting models.
  final pulumi.Input<String?>? compression,

  /// [Optional] The exported file format. Possible values include CSV, NEWLINE_DELIMITED_JSON, PARQUET or AVRO for tables and ML_TF_SAVED_MODEL or ML_XGBOOST_BOOSTER for models. The default value for tables is CSV. Tables with nested or repeated fields cannot be exported as CSV. The default value for models is ML_TF_SAVED_MODEL.
  final pulumi.Input<String?>? destinationFormat,

  /// [Pick one] DEPRECATED: Use destinationUris instead, passing only one URI as necessary. The fully-qualified Google Cloud Storage URI where the extracted table should be written.
  final pulumi.Input<String?>? destinationUri,

  /// [Pick one] A list of fully-qualified Google Cloud Storage URIs where the extracted table should be written.
  final pulumi.Input<List<String>?>? destinationUris,

  /// [Optional] Delimiter to use between fields in the exported data. Default is ','. Not applicable when extracting models.
  final pulumi.Input<String?>? fieldDelimiter,

  /// [Optional] Whether to print out a header row in the results. Default is true. Not applicable when extracting models.
  final pulumi.Input<bool?>? printHeader,

  /// A reference to the model being exported.
  final pulumi.Input<ModelReference?>? sourceModel,

  /// A reference to the table being exported.
  final pulumi.Input<TableReference?>? sourceTable,

  /// [Optional] If destinationFormat is set to "AVRO", this flag indicates whether to enable extracting applicable column types (such as TIMESTAMP) to their corresponding AVRO logical types (timestamp-micros), instead of only using their raw types (avro-long). Not applicable when extracting models.
  final pulumi.Input<bool?>? useAvroLogicalTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compression': ?compression,
      'destinationFormat': ?destinationFormat,
      'destinationUri': ?destinationUri,
      'destinationUris': ?destinationUris,
      'fieldDelimiter': ?fieldDelimiter,
      'printHeader': ?printHeader,
      'sourceModel':
          ?pulumi.Input.mapOptionalInputValue<
            ModelReference,
            Map<String, dynamic>
          >(sourceModel, (value) => value.toMap()),
      'sourceTable':
          ?pulumi.Input.mapOptionalInputValue<
            TableReference,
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
      destinationUri: pulumi.decodeOptionalInput(
        map['destinationUri'],
        pulumi.decodeString,
      ),
      destinationUris: pulumi.decodeOptionalInput(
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
        ModelReference.fromMap,
      ),
      sourceTable: pulumi.decodeOptionalObjectInput(
        map['sourceTable'],
        TableReference.fromMap,
      ),
      useAvroLogicalTypes: pulumi.decodeOptionalInput(
        map['useAvroLogicalTypes'],
        pulumi.decodeBool,
      ),
    );
  }
}
