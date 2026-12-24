// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'clustering_response.dart';
import 'connection_property_response.dart';
import 'destination_table_properties_response.dart';
import 'encryption_configuration_response.dart';
import 'hive_partitioning_options_response.dart';
import 'parquet_options_response.dart';
import 'range_partitioning_response.dart';
import 'table_reference_response.dart';
import 'table_schema_response.dart';
import 'time_partitioning_response.dart';

class const JobConfigurationLoadResponse({
  /// [Optional] Accept rows that are missing trailing optional columns. The missing values are treated as nulls. If false, records with missing trailing columns are treated as bad records, and if there are too many bad records, an invalid error is returned in the job result. The default value is false. Only applicable to CSV, ignored for other formats.
  required final pulumi.Input<bool> allowJaggedRows,

  /// Indicates if BigQuery should allow quoted data sections that contain newline characters in a CSV file. The default value is false.
  required final pulumi.Input<bool> allowQuotedNewlines,

  /// [Optional] Indicates if we should automatically infer the options and schema for CSV and JSON sources.
  required final pulumi.Input<bool> autodetect,

  /// [Beta] Clustering specification for the destination table. Must be specified with time-based partitioning, data in the table will be first partitioned and subsequently clustered.
  required final pulumi.Input<ClusteringResponse> clustering,

  /// Connection properties.
  required final pulumi.Input<List<ConnectionPropertyResponse>>
  connectionProperties,

  /// [Optional] Specifies whether the job is allowed to create new tables. The following values are supported: CREATE_IF_NEEDED: If the table does not exist, BigQuery creates the table. CREATE_NEVER: The table must already exist. If it does not, a 'notFound' error is returned in the job result. The default value is CREATE_IF_NEEDED. Creation, truncation and append actions occur as one atomic update upon job completion.
  required final pulumi.Input<String> createDisposition,

  /// If true, creates a new session, where session id will be a server generated random id. If false, runs query with an existing session_id passed in ConnectionProperty, otherwise runs the load job in non-session mode.
  required final pulumi.Input<bool> createSession,

  /// [Optional] Defines the list of possible SQL data types to which the source decimal values are converted. This list and the precision and the scale parameters of the decimal field determine the target type. In the order of NUMERIC, BIGNUMERIC, and STRING, a type is picked if it is in the specified list and if it supports the precision and the scale. STRING supports all precision and scale values. If none of the listed types supports the precision and the scale, the type supporting the widest range in the specified list is picked, and if a value exceeds the supported range when reading the data, an error will be thrown. Example: Suppose the value of this field is ["NUMERIC", "BIGNUMERIC"]. If (precision,scale) is: (38,9) -&gt; NUMERIC; (39,9) -&gt; BIGNUMERIC (NUMERIC cannot hold 30 integer digits); (38,10) -&gt; BIGNUMERIC (NUMERIC cannot hold 10 fractional digits); (76,38) -&gt; BIGNUMERIC; (77,38) -&gt; BIGNUMERIC (error if value exeeds supported range). This field cannot contain duplicate types. The order of the types in this field is ignored. For example, ["BIGNUMERIC", "NUMERIC"] is the same as ["NUMERIC", "BIGNUMERIC"] and NUMERIC always takes precedence over BIGNUMERIC. Defaults to ["NUMERIC", "STRING"] for ORC and ["NUMERIC"] for the other file formats.
  required final pulumi.Input<List<String>> decimalTargetTypes,

  /// Custom encryption configuration (e.g., Cloud KMS keys).
  required final pulumi.Input<EncryptionConfigurationResponse>
  destinationEncryptionConfiguration,

  /// [Required] The destination table to load the data into.
  required final pulumi.Input<TableReferenceResponse> destinationTable,

  /// [Beta] [Optional] Properties with which to create the destination table if it is new.
  required final pulumi.Input<DestinationTablePropertiesResponse>
  destinationTableProperties,

  /// [Optional] The character encoding of the data. The supported values are UTF-8 or ISO-8859-1. The default value is UTF-8. BigQuery decodes the data after the raw, binary data has been split using the values of the quote and fieldDelimiter properties.
  required final pulumi.Input<String> encoding,

  /// [Optional] The separator for fields in a CSV file. The separator can be any ISO-8859-1 single-byte character. To use a character in the range 128-255, you must encode the character as UTF8. BigQuery converts the string to ISO-8859-1 encoding, and then uses the first byte of the encoded string to split the data in its raw, binary state. BigQuery also supports the escape sequence "\t" to specify a tab separator. The default value is a comma (',').
  required final pulumi.Input<String> fieldDelimiter,

  /// [Optional] Specifies how source URIs are interpreted for constructing the file set to load. By default source URIs are expanded against the underlying storage. Other options include specifying manifest files. Only applicable to object storage systems.
  required final pulumi.Input<String> fileSetSpecType,

  /// [Optional] Options to configure hive partitioning support.
  required final pulumi.Input<HivePartitioningOptionsResponse>
  hivePartitioningOptions,

  /// [Optional] Indicates if BigQuery should allow extra values that are not represented in the table schema. If true, the extra values are ignored. If false, records with extra columns are treated as bad records, and if there are too many bad records, an invalid error is returned in the job result. The default value is false. The sourceFormat property determines what BigQuery treats as an extra value: CSV: Trailing columns JSON: Named values that don't match any column names
  required final pulumi.Input<bool> ignoreUnknownValues,

  /// [Optional] If sourceFormat is set to newline-delimited JSON, indicates whether it should be processed as a JSON variant such as GeoJSON. For a sourceFormat other than JSON, omit this field. If the sourceFormat is newline-delimited JSON: - for newline-delimited GeoJSON: set to GEOJSON.
  required final pulumi.Input<String> jsonExtension,

  /// [Optional] The maximum number of bad records that BigQuery can ignore when running the job. If the number of bad records exceeds this value, an invalid error is returned in the job result. This is only valid for CSV and JSON. The default value is 0, which requires that all records are valid.
  required final pulumi.Input<int> maxBadRecords,

  /// [Optional] Specifies a string that represents a null value in a CSV file. For example, if you specify "\N", BigQuery interprets "\N" as a null value when loading a CSV file. The default value is the empty string. If you set this property to a custom value, BigQuery throws an error if an empty string is present for all data types except for STRING and BYTE. For STRING and BYTE columns, BigQuery interprets the empty string as an empty value.
  required final pulumi.Input<String> nullMarker,

  /// [Optional] Options to configure parquet support.
  required final pulumi.Input<ParquetOptionsResponse> parquetOptions,

  /// [Optional] Preserves the embedded ASCII control characters (the first 32 characters in the ASCII-table, from '\x00' to '\x1F') when loading from CSV. Only applicable to CSV, ignored for other formats.
  required final pulumi.Input<bool> preserveAsciiControlCharacters,

  /// If sourceFormat is set to "DATASTORE_BACKUP", indicates which entity properties to load into BigQuery from a Cloud Datastore backup. Property names are case sensitive and must be top-level properties. If no properties are specified, BigQuery loads all properties. If any named property isn't found in the Cloud Datastore backup, an invalid error is returned in the job result.
  required final pulumi.Input<List<String>> projectionFields,

  /// [Optional] The value that is used to quote data sections in a CSV file. BigQuery converts the string to ISO-8859-1 encoding, and then uses the first byte of the encoded string to split the data in its raw, binary state. The default value is a double-quote ('"'). If your data does not contain quoted sections, set the property value to an empty string. If your data contains quoted newline characters, you must also set the allowQuotedNewlines property to true.
  required final pulumi.Input<String> quote,

  /// [TrustedTester] Range partitioning specification for this table. Only one of timePartitioning and rangePartitioning should be specified.
  required final pulumi.Input<RangePartitioningResponse> rangePartitioning,

  /// User provided referencing file with the expected reader schema, Available for the format: AVRO, PARQUET, ORC.
  required final pulumi.Input<String> referenceFileSchemaUri,

  /// [Optional] The schema for the destination table. The schema can be omitted if the destination table already exists, or if you're loading data from Google Cloud Datastore.
  required final pulumi.Input<TableSchemaResponse> schema,

  /// [Deprecated] The inline schema. For CSV schemas, specify as "Field1:Type1[,Field2:Type2]*". For example, "foo:STRING, bar:INTEGER, baz:FLOAT".
  required final pulumi.Input<String> schemaInline,

  /// [Deprecated] The format of the schemaInline property.
  required final pulumi.Input<String> schemaInlineFormat,

  /// Allows the schema of the destination table to be updated as a side effect of the load job if a schema is autodetected or supplied in the job configuration. Schema update options are supported in two cases: when writeDisposition is WRITE_APPEND; when writeDisposition is WRITE_TRUNCATE and the destination table is a partition of a table, specified by partition decorators. For normal tables, WRITE_TRUNCATE will always overwrite the schema. One or more of the following values are specified: ALLOW_FIELD_ADDITION: allow adding a nullable field to the schema. ALLOW_FIELD_RELAXATION: allow relaxing a required field in the original schema to nullable.
  required final pulumi.Input<List<String>> schemaUpdateOptions,

  /// [Optional] The number of rows at the top of a CSV file that BigQuery will skip when loading the data. The default value is 0. This property is useful if you have header rows in the file that should be skipped.
  required final pulumi.Input<int> skipLeadingRows,

  /// [Optional] The format of the data files. For CSV files, specify "CSV". For datastore backups, specify "DATASTORE_BACKUP". For newline-delimited JSON, specify "NEWLINE_DELIMITED_JSON". For Avro, specify "AVRO". For parquet, specify "PARQUET". For orc, specify "ORC". The default value is CSV.
  required final pulumi.Input<String> sourceFormat,

  /// [Required] The fully-qualified URIs that point to your data in Google Cloud. For Google Cloud Storage URIs: Each URI can contain one '*' wildcard character and it must come after the 'bucket' name. Size limits related to load jobs apply to external data sources. For Google Cloud Bigtable URIs: Exactly one URI can be specified and it has be a fully specified and valid HTTPS URL for a Google Cloud Bigtable table. For Google Cloud Datastore backups: Exactly one URI can be specified. Also, the '*' wildcard character is not allowed.
  required final pulumi.Input<List<String>> sourceUris,

  /// Time-based partitioning specification for the destination table. Only one of timePartitioning and rangePartitioning should be specified.
  required final pulumi.Input<TimePartitioningResponse> timePartitioning,

  /// [Optional] If sourceFormat is set to "AVRO", indicates whether to interpret logical types as the corresponding BigQuery data type (for example, TIMESTAMP), instead of using the raw type (for example, INTEGER).
  required final pulumi.Input<bool> useAvroLogicalTypes,

  /// [Optional] Specifies the action that occurs if the destination table already exists. The following values are supported: WRITE_TRUNCATE: If the table already exists, BigQuery overwrites the table data. WRITE_APPEND: If the table already exists, BigQuery appends the data to the table. WRITE_EMPTY: If the table already exists and contains data, a 'duplicate' error is returned in the job result. The default value is WRITE_APPEND. Each action is atomic and only occurs if BigQuery is able to complete the job successfully. Creation, truncation and append actions occur as one atomic update upon job completion.
  required final pulumi.Input<String> writeDisposition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowJaggedRows': allowJaggedRows,
      'allowQuotedNewlines': allowQuotedNewlines,
      'autodetect': autodetect,
      'clustering':
          pulumi.Input.mapInputValue<ClusteringResponse, Map<String, dynamic>>(
            clustering,
            (value) => value.toMap(),
          ),
      'connectionProperties':
          pulumi.Input.mapInputValue<
            List<ConnectionPropertyResponse>,
            List<Map<String, dynamic>>
          >(
            connectionProperties,
            (value) =>
                pulumi.Input.encodeList<
                  ConnectionPropertyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createDisposition': createDisposition,
      'createSession': createSession,
      'decimalTargetTypes': decimalTargetTypes,
      'destinationEncryptionConfiguration':
          pulumi.Input.mapInputValue<
            EncryptionConfigurationResponse,
            Map<String, dynamic>
          >(destinationEncryptionConfiguration, (value) => value.toMap()),
      'destinationTable':
          pulumi.Input.mapInputValue<
            TableReferenceResponse,
            Map<String, dynamic>
          >(destinationTable, (value) => value.toMap()),
      'destinationTableProperties':
          pulumi.Input.mapInputValue<
            DestinationTablePropertiesResponse,
            Map<String, dynamic>
          >(destinationTableProperties, (value) => value.toMap()),
      'encoding': encoding,
      'fieldDelimiter': fieldDelimiter,
      'fileSetSpecType': fileSetSpecType,
      'hivePartitioningOptions':
          pulumi.Input.mapInputValue<
            HivePartitioningOptionsResponse,
            Map<String, dynamic>
          >(hivePartitioningOptions, (value) => value.toMap()),
      'ignoreUnknownValues': ignoreUnknownValues,
      'jsonExtension': jsonExtension,
      'maxBadRecords': maxBadRecords,
      'nullMarker': nullMarker,
      'parquetOptions':
          pulumi.Input.mapInputValue<
            ParquetOptionsResponse,
            Map<String, dynamic>
          >(parquetOptions, (value) => value.toMap()),
      'preserveAsciiControlCharacters': preserveAsciiControlCharacters,
      'projectionFields': projectionFields,
      'quote': quote,
      'rangePartitioning':
          pulumi.Input.mapInputValue<
            RangePartitioningResponse,
            Map<String, dynamic>
          >(rangePartitioning, (value) => value.toMap()),
      'referenceFileSchemaUri': referenceFileSchemaUri,
      'schema':
          pulumi.Input.mapInputValue<TableSchemaResponse, Map<String, dynamic>>(
            schema,
            (value) => value.toMap(),
          ),
      'schemaInline': schemaInline,
      'schemaInlineFormat': schemaInlineFormat,
      'schemaUpdateOptions': schemaUpdateOptions,
      'skipLeadingRows': skipLeadingRows,
      'sourceFormat': sourceFormat,
      'sourceUris': sourceUris,
      'timePartitioning':
          pulumi.Input.mapInputValue<
            TimePartitioningResponse,
            Map<String, dynamic>
          >(timePartitioning, (value) => value.toMap()),
      'useAvroLogicalTypes': useAvroLogicalTypes,
      'writeDisposition': writeDisposition,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowJaggedRows: pulumi.decodeInput(
        map['allowJaggedRows'],
        pulumi.decodeBool,
      ),
      allowQuotedNewlines: pulumi.decodeInput(
        map['allowQuotedNewlines'],
        pulumi.decodeBool,
      ),
      autodetect: pulumi.decodeInput(map['autodetect'], pulumi.decodeBool),
      clustering: pulumi.decodeObjectInput(
        map['clustering'],
        ClusteringResponse.fromMap,
      ),
      connectionProperties: pulumi.decodeInput(
        map['connectionProperties'],
        (value) =>
            pulumi.decodeObjectList(value, ConnectionPropertyResponse.fromMap),
      ),
      createDisposition: pulumi.decodeInput(
        map['createDisposition'],
        pulumi.decodeString,
      ),
      createSession: pulumi.decodeInput(
        map['createSession'],
        pulumi.decodeBool,
      ),
      decimalTargetTypes: pulumi.decodeInput(
        map['decimalTargetTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destinationEncryptionConfiguration: pulumi.decodeObjectInput(
        map['destinationEncryptionConfiguration'],
        EncryptionConfigurationResponse.fromMap,
      ),
      destinationTable: pulumi.decodeObjectInput(
        map['destinationTable'],
        TableReferenceResponse.fromMap,
      ),
      destinationTableProperties: pulumi.decodeObjectInput(
        map['destinationTableProperties'],
        DestinationTablePropertiesResponse.fromMap,
      ),
      encoding: pulumi.decodeInput(map['encoding'], pulumi.decodeString),
      fieldDelimiter: pulumi.decodeInput(
        map['fieldDelimiter'],
        pulumi.decodeString,
      ),
      fileSetSpecType: pulumi.decodeInput(
        map['fileSetSpecType'],
        pulumi.decodeString,
      ),
      hivePartitioningOptions: pulumi.decodeObjectInput(
        map['hivePartitioningOptions'],
        HivePartitioningOptionsResponse.fromMap,
      ),
      ignoreUnknownValues: pulumi.decodeInput(
        map['ignoreUnknownValues'],
        pulumi.decodeBool,
      ),
      jsonExtension: pulumi.decodeInput(
        map['jsonExtension'],
        pulumi.decodeString,
      ),
      maxBadRecords: pulumi.decodeInput(map['maxBadRecords'], pulumi.decodeInt),
      nullMarker: pulumi.decodeInput(map['nullMarker'], pulumi.decodeString),
      parquetOptions: pulumi.decodeObjectInput(
        map['parquetOptions'],
        ParquetOptionsResponse.fromMap,
      ),
      preserveAsciiControlCharacters: pulumi.decodeInput(
        map['preserveAsciiControlCharacters'],
        pulumi.decodeBool,
      ),
      projectionFields: pulumi.decodeInput(
        map['projectionFields'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      quote: pulumi.decodeInput(map['quote'], pulumi.decodeString),
      rangePartitioning: pulumi.decodeObjectInput(
        map['rangePartitioning'],
        RangePartitioningResponse.fromMap,
      ),
      referenceFileSchemaUri: pulumi.decodeInput(
        map['referenceFileSchemaUri'],
        pulumi.decodeString,
      ),
      schema: pulumi.decodeObjectInput(
        map['schema'],
        TableSchemaResponse.fromMap,
      ),
      schemaInline: pulumi.decodeInput(
        map['schemaInline'],
        pulumi.decodeString,
      ),
      schemaInlineFormat: pulumi.decodeInput(
        map['schemaInlineFormat'],
        pulumi.decodeString,
      ),
      schemaUpdateOptions: pulumi.decodeInput(
        map['schemaUpdateOptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      skipLeadingRows: pulumi.decodeInput(
        map['skipLeadingRows'],
        pulumi.decodeInt,
      ),
      sourceFormat: pulumi.decodeInput(
        map['sourceFormat'],
        pulumi.decodeString,
      ),
      sourceUris: pulumi.decodeInput(
        map['sourceUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      timePartitioning: pulumi.decodeObjectInput(
        map['timePartitioning'],
        TimePartitioningResponse.fromMap,
      ),
      useAvroLogicalTypes: pulumi.decodeInput(
        map['useAvroLogicalTypes'],
        pulumi.decodeBool,
      ),
      writeDisposition: pulumi.decodeInput(
        map['writeDisposition'],
        pulumi.decodeString,
      ),
    );
  }
}
