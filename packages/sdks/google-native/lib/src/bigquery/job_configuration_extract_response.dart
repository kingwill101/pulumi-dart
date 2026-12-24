// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'model_reference_response.dart';
import 'table_reference_response.dart';

class const JobConfigurationExtractResponse({
  /// [Optional] The compression type to use for exported files. Possible values include GZIP, DEFLATE, SNAPPY, and NONE. The default value is NONE. DEFLATE and SNAPPY are only supported for Avro. Not applicable when extracting models.
  required final pulumi.Input<String> compression,

  /// [Optional] The exported file format. Possible values include CSV, NEWLINE_DELIMITED_JSON, PARQUET or AVRO for tables and ML_TF_SAVED_MODEL or ML_XGBOOST_BOOSTER for models. The default value for tables is CSV. Tables with nested or repeated fields cannot be exported as CSV. The default value for models is ML_TF_SAVED_MODEL.
  required final pulumi.Input<String> destinationFormat,

  /// [Pick one] DEPRECATED: Use destinationUris instead, passing only one URI as necessary. The fully-qualified Google Cloud Storage URI where the extracted table should be written.
  required final pulumi.Input<String> destinationUri,

  /// [Pick one] A list of fully-qualified Google Cloud Storage URIs where the extracted table should be written.
  required final pulumi.Input<List<String>> destinationUris,

  /// [Optional] Delimiter to use between fields in the exported data. Default is ','. Not applicable when extracting models.
  required final pulumi.Input<String> fieldDelimiter,

  /// [Optional] Whether to print out a header row in the results. Default is true. Not applicable when extracting models.
  required final pulumi.Input<bool> printHeader,

  /// A reference to the model being exported.
  required final pulumi.Input<ModelReferenceResponse> sourceModel,

  /// A reference to the table being exported.
  required final pulumi.Input<TableReferenceResponse> sourceTable,

  /// [Optional] If destinationFormat is set to "AVRO", this flag indicates whether to enable extracting applicable column types (such as TIMESTAMP) to their corresponding AVRO logical types (timestamp-micros), instead of only using their raw types (avro-long). Not applicable when extracting models.
  required final pulumi.Input<bool> useAvroLogicalTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compression': compression,
      'destinationFormat': destinationFormat,
      'destinationUri': destinationUri,
      'destinationUris': destinationUris,
      'fieldDelimiter': fieldDelimiter,
      'printHeader': printHeader,
      'sourceModel':
          pulumi.Input.mapInputValue<
            ModelReferenceResponse,
            Map<String, dynamic>
          >(sourceModel, (value) => value.toMap()),
      'sourceTable':
          pulumi.Input.mapInputValue<
            TableReferenceResponse,
            Map<String, dynamic>
          >(sourceTable, (value) => value.toMap()),
      'useAvroLogicalTypes': useAvroLogicalTypes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compression: pulumi.decodeInput(map['compression'], pulumi.decodeString),
      destinationFormat: pulumi.decodeInput(
        map['destinationFormat'],
        pulumi.decodeString,
      ),
      destinationUri: pulumi.decodeInput(
        map['destinationUri'],
        pulumi.decodeString,
      ),
      destinationUris: pulumi.decodeInput(
        map['destinationUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      fieldDelimiter: pulumi.decodeInput(
        map['fieldDelimiter'],
        pulumi.decodeString,
      ),
      printHeader: pulumi.decodeInput(map['printHeader'], pulumi.decodeBool),
      sourceModel: pulumi.decodeObjectInput(
        map['sourceModel'],
        ModelReferenceResponse.fromMap,
      ),
      sourceTable: pulumi.decodeObjectInput(
        map['sourceTable'],
        TableReferenceResponse.fromMap,
      ),
      useAvroLogicalTypes: pulumi.decodeInput(
        map['useAvroLogicalTypes'],
        pulumi.decodeBool,
      ),
    );
  }
}
