// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_table_external_data_configuration_avro_option.dart';
import 'get_table_external_data_configuration_bigtable_option.dart';
import 'get_table_external_data_configuration_csv_option.dart';
import 'get_table_external_data_configuration_google_sheets_option.dart';
import 'get_table_external_data_configuration_hive_partitioning_option.dart';
import 'get_table_external_data_configuration_json_option.dart';
import 'get_table_external_data_configuration_parquet_option.dart';

class const GetTableExternalDataConfiguration({
  /// Let BigQuery try to autodetect the schema and format of the table.
  required final pulumi.Input<bool> autodetect,

  /// Additional options if sourceFormat is set to "AVRO"
  required final pulumi.Input<List<GetTableExternalDataConfigurationAvroOption>>
  avroOptions,

  /// Additional options if sourceFormat is set to BIGTABLE.
  required final pulumi.Input<
    List<GetTableExternalDataConfigurationBigtableOption>
  >
  bigtableOptions,

  /// The compression type of the data source. Valid values are "NONE" or "GZIP".
  required final pulumi.Input<String> compression,

  /// The connection specifying the credentials to be used to read external storage, such as Azure Blob, Cloud Storage, or S3. The connectionId can have the form "&lt;project&gt;.&lt;location&gt;.&lt;connection_id&gt;" or "projects/&lt;project&gt;/locations/&lt;location&gt;/connections/&lt;connection_id&gt;".
  required final pulumi.Input<String> connectionId,

  /// Additional properties to set if sourceFormat is set to "CSV".
  required final pulumi.Input<List<GetTableExternalDataConfigurationCsvOption>>
  csvOptions,

  /// The data types that could be used as a target type when converting decimal values.
  required final pulumi.Input<List<String>> decimalTargetTypes,

  /// Specifies how source URIs are interpreted for constructing the file set to load.  By default source URIs are expanded against the underlying storage.  Other options include specifying manifest files. Only applicable to object storage systems.
  required final pulumi.Input<String> fileSetSpecType,

  /// Additional options if sourceFormat is set to "GOOGLE_SHEETS".
  required final pulumi.Input<
    List<GetTableExternalDataConfigurationGoogleSheetsOption>
  >
  googleSheetsOptions,

  /// When set, configures hive partitioning support. Not all storage formats support hive partitioning -- requesting hive partitioning on an unsupported format will lead to an error, as will providing an invalid specification.
  required final pulumi.Input<
    List<GetTableExternalDataConfigurationHivePartitioningOption>
  >
  hivePartitioningOptions,

  /// Indicates if BigQuery should allow extra values that are not represented in the table schema. If true, the extra values are ignored. If false, records with extra columns are treated as bad records, and if there are too many bad records, an invalid error is returned in the job result. The default value is false.
  required final pulumi.Input<bool> ignoreUnknownValues,

  /// Load option to be used together with sourceFormat newline-delimited JSON to indicate that a variant of JSON is being loaded. To load newline-delimited GeoJSON, specify GEOJSON (and sourceFormat must be set to NEWLINE_DELIMITED_JSON).
  required final pulumi.Input<String> jsonExtension,

  /// Additional properties to set if sourceFormat is set to JSON.
  required final pulumi.Input<List<GetTableExternalDataConfigurationJsonOption>>
  jsonOptions,

  /// The maximum number of bad records that BigQuery can ignore when reading data.
  required final pulumi.Input<int> maxBadRecords,

  /// Metadata Cache Mode for the table. Set this to enable caching of metadata from external data source.
  required final pulumi.Input<String> metadataCacheMode,

  /// Object Metadata is used to create Object Tables. Object Tables contain a listing of objects (with their metadata) found at the sourceUris. If ObjectMetadata is set, sourceFormat should be omitted.
  required final pulumi.Input<String> objectMetadata,

  /// Additional properties to set if sourceFormat is set to PARQUET.
  required final pulumi.Input<
    List<GetTableExternalDataConfigurationParquetOption>
  >
  parquetOptions,

  /// When creating an external table, the user can provide a reference file with the table schema. This is enabled for the following formats: AVRO, PARQUET, ORC.
  required final pulumi.Input<String> referenceFileSchemaUri,

  /// A JSON schema for the external table. Schema is required for CSV and JSON formats and is disallowed for Google Cloud Bigtable, Cloud Datastore backups, and Avro formats when using external tables.
  required final pulumi.Input<String> schema,

  /// Please see sourceFormat under ExternalDataConfiguration in Bigquery's public API documentation (https://cloud.google.com/bigquery/docs/reference/rest/v2/tables#externaldataconfiguration) for supported formats. To use "GOOGLE_SHEETS" the scopes must include "googleapis.com/auth/drive.readonly".
  required final pulumi.Input<String> sourceFormat,

  /// A list of the fully-qualified URIs that point to your data in Google Cloud.
  required final pulumi.Input<List<String>> sourceUris,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autodetect': autodetect,
      'avroOptions':
          pulumi.Input.mapInputValue<
            List<GetTableExternalDataConfigurationAvroOption>,
            List<Map<String, dynamic>>
          >(
            avroOptions,
            (value) =>
                pulumi.Input.encodeList<
                  GetTableExternalDataConfigurationAvroOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'bigtableOptions':
          pulumi.Input.mapInputValue<
            List<GetTableExternalDataConfigurationBigtableOption>,
            List<Map<String, dynamic>>
          >(
            bigtableOptions,
            (value) =>
                pulumi.Input.encodeList<
                  GetTableExternalDataConfigurationBigtableOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'compression': compression,
      'connectionId': connectionId,
      'csvOptions':
          pulumi.Input.mapInputValue<
            List<GetTableExternalDataConfigurationCsvOption>,
            List<Map<String, dynamic>>
          >(
            csvOptions,
            (value) =>
                pulumi.Input.encodeList<
                  GetTableExternalDataConfigurationCsvOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'decimalTargetTypes': decimalTargetTypes,
      'fileSetSpecType': fileSetSpecType,
      'googleSheetsOptions':
          pulumi.Input.mapInputValue<
            List<GetTableExternalDataConfigurationGoogleSheetsOption>,
            List<Map<String, dynamic>>
          >(
            googleSheetsOptions,
            (value) =>
                pulumi.Input.encodeList<
                  GetTableExternalDataConfigurationGoogleSheetsOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'hivePartitioningOptions':
          pulumi.Input.mapInputValue<
            List<GetTableExternalDataConfigurationHivePartitioningOption>,
            List<Map<String, dynamic>>
          >(
            hivePartitioningOptions,
            (value) =>
                pulumi.Input.encodeList<
                  GetTableExternalDataConfigurationHivePartitioningOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ignoreUnknownValues': ignoreUnknownValues,
      'jsonExtension': jsonExtension,
      'jsonOptions':
          pulumi.Input.mapInputValue<
            List<GetTableExternalDataConfigurationJsonOption>,
            List<Map<String, dynamic>>
          >(
            jsonOptions,
            (value) =>
                pulumi.Input.encodeList<
                  GetTableExternalDataConfigurationJsonOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maxBadRecords': maxBadRecords,
      'metadataCacheMode': metadataCacheMode,
      'objectMetadata': objectMetadata,
      'parquetOptions':
          pulumi.Input.mapInputValue<
            List<GetTableExternalDataConfigurationParquetOption>,
            List<Map<String, dynamic>>
          >(
            parquetOptions,
            (value) =>
                pulumi.Input.encodeList<
                  GetTableExternalDataConfigurationParquetOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'referenceFileSchemaUri': referenceFileSchemaUri,
      'schema': schema,
      'sourceFormat': sourceFormat,
      'sourceUris': sourceUris,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autodetect: pulumi.decodeInput(map['autodetect'], pulumi.decodeBool),
      avroOptions: pulumi.decodeInput(
        map['avroOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTableExternalDataConfigurationAvroOption.fromMap,
        ),
      ),
      bigtableOptions: pulumi.decodeInput(
        map['bigtableOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTableExternalDataConfigurationBigtableOption.fromMap,
        ),
      ),
      compression: pulumi.decodeInput(map['compression'], pulumi.decodeString),
      connectionId: pulumi.decodeInput(
        map['connectionId'],
        pulumi.decodeString,
      ),
      csvOptions: pulumi.decodeInput(
        map['csvOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTableExternalDataConfigurationCsvOption.fromMap,
        ),
      ),
      decimalTargetTypes: pulumi.decodeInput(
        map['decimalTargetTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      fileSetSpecType: pulumi.decodeInput(
        map['fileSetSpecType'],
        pulumi.decodeString,
      ),
      googleSheetsOptions: pulumi.decodeInput(
        map['googleSheetsOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTableExternalDataConfigurationGoogleSheetsOption.fromMap,
        ),
      ),
      hivePartitioningOptions: pulumi.decodeInput(
        map['hivePartitioningOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTableExternalDataConfigurationHivePartitioningOption.fromMap,
        ),
      ),
      ignoreUnknownValues: pulumi.decodeInput(
        map['ignoreUnknownValues'],
        pulumi.decodeBool,
      ),
      jsonExtension: pulumi.decodeInput(
        map['jsonExtension'],
        pulumi.decodeString,
      ),
      jsonOptions: pulumi.decodeInput(
        map['jsonOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTableExternalDataConfigurationJsonOption.fromMap,
        ),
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
      parquetOptions: pulumi.decodeInput(
        map['parquetOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTableExternalDataConfigurationParquetOption.fromMap,
        ),
      ),
      referenceFileSchemaUri: pulumi.decodeInput(
        map['referenceFileSchemaUri'],
        pulumi.decodeString,
      ),
      schema: pulumi.decodeInput(map['schema'], pulumi.decodeString),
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
