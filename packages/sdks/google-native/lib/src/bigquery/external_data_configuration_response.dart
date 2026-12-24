// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'avro_options_response.dart';
import 'bigtable_options_response.dart';
import 'csv_options_response.dart';
import 'google_sheets_options_response.dart';
import 'hive_partitioning_options_response.dart';
import 'json_options_response.dart';
import 'parquet_options_response.dart';
import 'table_schema_response.dart';

class const ExternalDataConfigurationResponse({
  /// Try to detect schema and format options automatically. Any option specified explicitly will be honored.
  required final pulumi.Input<bool> autodetect,

  /// Additional properties to set if sourceFormat is set to Avro.
  required final pulumi.Input<AvroOptionsResponse> avroOptions,

  /// [Optional] Additional options if sourceFormat is set to BIGTABLE.
  required final pulumi.Input<BigtableOptionsResponse> bigtableOptions,

  /// [Optional] The compression type of the data source. Possible values include GZIP and NONE. The default value is NONE. This setting is ignored for Google Cloud Bigtable, Google Cloud Datastore backups and Avro formats.
  required final pulumi.Input<String> compression,

  /// [Optional, Trusted Tester] Connection for external data source.
  required final pulumi.Input<String> connectionId,

  /// Additional properties to set if sourceFormat is set to CSV.
  required final pulumi.Input<CsvOptionsResponse> csvOptions,

  /// [Optional] Defines the list of possible SQL data types to which the source decimal values are converted. This list and the precision and the scale parameters of the decimal field determine the target type. In the order of NUMERIC, BIGNUMERIC, and STRING, a type is picked if it is in the specified list and if it supports the precision and the scale. STRING supports all precision and scale values. If none of the listed types supports the precision and the scale, the type supporting the widest range in the specified list is picked, and if a value exceeds the supported range when reading the data, an error will be thrown. Example: Suppose the value of this field is ["NUMERIC", "BIGNUMERIC"]. If (precision,scale) is: (38,9) -&gt; NUMERIC; (39,9) -&gt; BIGNUMERIC (NUMERIC cannot hold 30 integer digits); (38,10) -&gt; BIGNUMERIC (NUMERIC cannot hold 10 fractional digits); (76,38) -&gt; BIGNUMERIC; (77,38) -&gt; BIGNUMERIC (error if value exeeds supported range). This field cannot contain duplicate types. The order of the types in this field is ignored. For example, ["BIGNUMERIC", "NUMERIC"] is the same as ["NUMERIC", "BIGNUMERIC"] and NUMERIC always takes precedence over BIGNUMERIC. Defaults to ["NUMERIC", "STRING"] for ORC and ["NUMERIC"] for the other file formats.
  required final pulumi.Input<List<String>> decimalTargetTypes,

  /// [Optional] Specifies how source URIs are interpreted for constructing the file set to load. By default source URIs are expanded against the underlying storage. Other options include specifying manifest files. Only applicable to object storage systems.
  required final pulumi.Input<String> fileSetSpecType,

  /// [Optional] Additional options if sourceFormat is set to GOOGLE_SHEETS.
  required final pulumi.Input<GoogleSheetsOptionsResponse> googleSheetsOptions,

  /// [Optional] Options to configure hive partitioning support.
  required final pulumi.Input<HivePartitioningOptionsResponse>
  hivePartitioningOptions,

  /// [Optional] Indicates if BigQuery should allow extra values that are not represented in the table schema. If true, the extra values are ignored. If false, records with extra columns are treated as bad records, and if there are too many bad records, an invalid error is returned in the job result. The default value is false. The sourceFormat property determines what BigQuery treats as an extra value: CSV: Trailing columns JSON: Named values that don't match any column names Google Cloud Bigtable: This setting is ignored. Google Cloud Datastore backups: This setting is ignored. Avro: This setting is ignored.
  required final pulumi.Input<bool> ignoreUnknownValues,

  /// Additional properties to set if `sourceFormat` is set to `NEWLINE_DELIMITED_JSON`.
  required final pulumi.Input<JsonOptionsResponse> jsonOptions,

  /// [Optional] The maximum number of bad records that BigQuery can ignore when reading data. If the number of bad records exceeds this value, an invalid error is returned in the job result. This is only valid for CSV, JSON, and Google Sheets. The default value is 0, which requires that all records are valid. This setting is ignored for Google Cloud Bigtable, Google Cloud Datastore backups and Avro formats.
  required final pulumi.Input<int> maxBadRecords,

  /// [Optional] Metadata Cache Mode for the table. Set this to enable caching of metadata from external data source.
  required final pulumi.Input<String> metadataCacheMode,

  /// ObjectMetadata is used to create Object Tables. Object Tables contain a listing of objects (with their metadata) found at the source_uris. If ObjectMetadata is set, source_format should be omitted. Currently SIMPLE is the only supported Object Metadata type.
  required final pulumi.Input<String> objectMetadata,

  /// Additional properties to set if sourceFormat is set to Parquet.
  required final pulumi.Input<ParquetOptionsResponse> parquetOptions,

  /// [Optional] Provide a referencing file with the expected table schema. Enabled for the format: AVRO, PARQUET, ORC.
  required final pulumi.Input<String> referenceFileSchemaUri,

  /// [Optional] The schema for the data. Schema is required for CSV and JSON formats. Schema is disallowed for Google Cloud Bigtable, Cloud Datastore backups, and Avro formats.
  required final pulumi.Input<TableSchemaResponse> schema,

  /// [Required] The data format. For CSV files, specify "CSV". For Google sheets, specify "GOOGLE_SHEETS". For newline-delimited JSON, specify "NEWLINE_DELIMITED_JSON". For Avro files, specify "AVRO". For Google Cloud Datastore backups, specify "DATASTORE_BACKUP". [Beta] For Google Cloud Bigtable, specify "BIGTABLE".
  required final pulumi.Input<String> sourceFormat,

  /// [Required] The fully-qualified URIs that point to your data in Google Cloud. For Google Cloud Storage URIs: Each URI can contain one '*' wildcard character and it must come after the 'bucket' name. Size limits related to load jobs apply to external data sources. For Google Cloud Bigtable URIs: Exactly one URI can be specified and it has be a fully specified and valid HTTPS URL for a Google Cloud Bigtable table. For Google Cloud Datastore backups, exactly one URI can be specified. Also, the '*' wildcard character is not allowed.
  required final pulumi.Input<List<String>> sourceUris,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autodetect': autodetect,
      'avroOptions':
          pulumi.Input.mapInputValue<AvroOptionsResponse, Map<String, dynamic>>(
            avroOptions,
            (value) => value.toMap(),
          ),
      'bigtableOptions':
          pulumi.Input.mapInputValue<
            BigtableOptionsResponse,
            Map<String, dynamic>
          >(bigtableOptions, (value) => value.toMap()),
      'compression': compression,
      'connectionId': connectionId,
      'csvOptions':
          pulumi.Input.mapInputValue<CsvOptionsResponse, Map<String, dynamic>>(
            csvOptions,
            (value) => value.toMap(),
          ),
      'decimalTargetTypes': decimalTargetTypes,
      'fileSetSpecType': fileSetSpecType,
      'googleSheetsOptions':
          pulumi.Input.mapInputValue<
            GoogleSheetsOptionsResponse,
            Map<String, dynamic>
          >(googleSheetsOptions, (value) => value.toMap()),
      'hivePartitioningOptions':
          pulumi.Input.mapInputValue<
            HivePartitioningOptionsResponse,
            Map<String, dynamic>
          >(hivePartitioningOptions, (value) => value.toMap()),
      'ignoreUnknownValues': ignoreUnknownValues,
      'jsonOptions':
          pulumi.Input.mapInputValue<JsonOptionsResponse, Map<String, dynamic>>(
            jsonOptions,
            (value) => value.toMap(),
          ),
      'maxBadRecords': maxBadRecords,
      'metadataCacheMode': metadataCacheMode,
      'objectMetadata': objectMetadata,
      'parquetOptions':
          pulumi.Input.mapInputValue<
            ParquetOptionsResponse,
            Map<String, dynamic>
          >(parquetOptions, (value) => value.toMap()),
      'referenceFileSchemaUri': referenceFileSchemaUri,
      'schema':
          pulumi.Input.mapInputValue<TableSchemaResponse, Map<String, dynamic>>(
            schema,
            (value) => value.toMap(),
          ),
      'sourceFormat': sourceFormat,
      'sourceUris': sourceUris,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autodetect: pulumi.decodeInput(map['autodetect'], pulumi.decodeBool),
      avroOptions: pulumi.decodeObjectInput(
        map['avroOptions'],
        AvroOptionsResponse.fromMap,
      ),
      bigtableOptions: pulumi.decodeObjectInput(
        map['bigtableOptions'],
        BigtableOptionsResponse.fromMap,
      ),
      compression: pulumi.decodeInput(map['compression'], pulumi.decodeString),
      connectionId: pulumi.decodeInput(
        map['connectionId'],
        pulumi.decodeString,
      ),
      csvOptions: pulumi.decodeObjectInput(
        map['csvOptions'],
        CsvOptionsResponse.fromMap,
      ),
      decimalTargetTypes: pulumi.decodeInput(
        map['decimalTargetTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      fileSetSpecType: pulumi.decodeInput(
        map['fileSetSpecType'],
        pulumi.decodeString,
      ),
      googleSheetsOptions: pulumi.decodeObjectInput(
        map['googleSheetsOptions'],
        GoogleSheetsOptionsResponse.fromMap,
      ),
      hivePartitioningOptions: pulumi.decodeObjectInput(
        map['hivePartitioningOptions'],
        HivePartitioningOptionsResponse.fromMap,
      ),
      ignoreUnknownValues: pulumi.decodeInput(
        map['ignoreUnknownValues'],
        pulumi.decodeBool,
      ),
      jsonOptions: pulumi.decodeObjectInput(
        map['jsonOptions'],
        JsonOptionsResponse.fromMap,
      ),
      maxBadRecords: pulumi.decodeInput(map['maxBadRecords'], pulumi.decodeInt),
      metadataCacheMode: pulumi.decodeInput(
        map['metadataCacheMode'],
        pulumi.decodeString,
      ),
      objectMetadata: pulumi.decodeInput(
        map['objectMetadata'],
        pulumi.decodeString,
      ),
      parquetOptions: pulumi.decodeObjectInput(
        map['parquetOptions'],
        ParquetOptionsResponse.fromMap,
      ),
      referenceFileSchemaUri: pulumi.decodeInput(
        map['referenceFileSchemaUri'],
        pulumi.decodeString,
      ),
      schema: pulumi.decodeObjectInput(
        map['schema'],
        TableSchemaResponse.fromMap,
      ),
      sourceFormat: pulumi.decodeInput(
        map['sourceFormat'],
        pulumi.decodeString,
      ),
      sourceUris: pulumi.decodeInput(
        map['sourceUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
