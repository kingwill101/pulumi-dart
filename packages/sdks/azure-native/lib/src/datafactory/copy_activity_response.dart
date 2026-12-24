import 'package:pulumi/pulumi.dart' as pulumi;

import 'activity_dependency_response.dart';
import 'activity_policy_response.dart';
import 'amazon_mwssource_response.dart';
import 'amazon_rds_for_oracle_source_response.dart';
import 'amazon_rds_for_sql_server_source_response.dart';
import 'amazon_redshift_source_response.dart';
import 'avro_sink_response.dart';
import 'avro_source_response.dart';
import 'azure_blob_fssink_response.dart';
import 'azure_blob_fssource_response.dart';
import 'azure_data_explorer_sink_response.dart';
import 'azure_data_explorer_source_response.dart';
import 'azure_data_lake_store_sink_response.dart';
import 'azure_data_lake_store_source_response.dart';
import 'azure_databricks_delta_lake_sink_response.dart';
import 'azure_databricks_delta_lake_source_response.dart';
import 'azure_maria_dbsource_response.dart';
import 'azure_my_sql_sink_response.dart';
import 'azure_my_sql_source_response.dart';
import 'azure_postgre_sql_sink_response.dart';
import 'azure_postgre_sql_source_response.dart';
import 'azure_queue_sink_response.dart';
import 'azure_search_index_sink_response.dart';
import 'azure_sql_sink_response.dart';
import 'azure_sql_source_response.dart';
import 'azure_table_sink_response.dart';
import 'azure_table_source_response.dart';
import 'binary_sink_response.dart';
import 'binary_source_response.dart';
import 'blob_sink_response.dart';
import 'blob_source_response.dart';
import 'cassandra_source_response.dart';
import 'common_data_service_for_apps_sink_response.dart';
import 'common_data_service_for_apps_source_response.dart';
import 'concur_source_response.dart';
import 'cosmos_db_mongo_db_api_sink_response.dart';
import 'cosmos_db_mongo_db_api_source_response.dart';
import 'cosmos_db_sql_api_sink_response.dart';
import 'cosmos_db_sql_api_source_response.dart';
import 'couchbase_source_response.dart';
import 'dataset_reference_response.dart';
import 'db2_source_response.dart';
import 'delimited_text_sink_response.dart';
import 'delimited_text_source_response.dart';
import 'document_db_collection_sink_response.dart';
import 'document_db_collection_source_response.dart';
import 'drill_source_response.dart';
import 'dynamics_axsource_response.dart';
import 'dynamics_crm_sink_response.dart';
import 'dynamics_crm_source_response.dart';
import 'dynamics_sink_response.dart';
import 'dynamics_source_response.dart';
import 'eloqua_source_response.dart';
import 'excel_source_response.dart';
import 'file_system_sink_response.dart';
import 'file_system_source_response.dart';
import 'google_ad_words_source_response.dart';
import 'google_big_query_source_response.dart';
import 'google_big_query_v2_source_response.dart';
import 'greenplum_source_response.dart';
import 'hbase_source_response.dart';
import 'hdfs_source_response.dart';
import 'hive_source_response.dart';
import 'http_source_response.dart';
import 'hubspot_source_response.dart';
import 'iceberg_sink_response.dart';
import 'impala_source_response.dart';
import 'informix_sink_response.dart';
import 'informix_source_response.dart';
import 'jira_source_response.dart';
import 'json_sink_response.dart';
import 'json_source_response.dart';
import 'lake_house_table_sink_response.dart';
import 'lake_house_table_source_response.dart';
import 'linked_service_reference_response.dart';
import 'log_settings_response.dart';
import 'log_storage_settings_response.dart';
import 'magento_source_response.dart';
import 'maria_dbsource_response.dart';
import 'marketo_source_response.dart';
import 'microsoft_access_sink_response.dart';
import 'microsoft_access_source_response.dart';
import 'mongo_db_atlas_sink_response.dart';
import 'mongo_db_atlas_source_response.dart';
import 'mongo_db_source_response.dart';
import 'mongo_db_v2_sink_response.dart';
import 'mongo_db_v2_source_response.dart';
import 'my_sql_source_response.dart';
import 'netezza_source_response.dart';
import 'odata_source_response.dart';
import 'odbc_sink_response.dart';
import 'odbc_source_response.dart';
import 'office365_source_response.dart';
import 'oracle_service_cloud_source_response.dart';
import 'oracle_sink_response.dart';
import 'oracle_source_response.dart';
import 'orc_sink_response.dart';
import 'orc_source_response.dart';
import 'parquet_sink_response.dart';
import 'parquet_source_response.dart';
import 'paypal_source_response.dart';
import 'phoenix_source_response.dart';
import 'postgre_sql_source_response.dart';
import 'postgre_sql_v2_source_response.dart';
import 'presto_source_response.dart';
import 'quick_books_source_response.dart';
import 'redirect_incompatible_row_settings_response.dart';
import 'relational_source_response.dart';
import 'responsys_source_response.dart';
import 'rest_sink_response.dart';
import 'rest_source_response.dart';
import 'salesforce_marketing_cloud_source_response.dart';
import 'salesforce_service_cloud_sink_response.dart';
import 'salesforce_service_cloud_source_response.dart';
import 'salesforce_service_cloud_v2_sink_response.dart';
import 'salesforce_service_cloud_v2_source_response.dart';
import 'salesforce_sink_response.dart';
import 'salesforce_source_response.dart';
import 'salesforce_v2_sink_response.dart';
import 'salesforce_v2_source_response.dart';
import 'sap_bw_source_response.dart';
import 'sap_cloud_for_customer_sink_response.dart';
import 'sap_cloud_for_customer_source_response.dart';
import 'sap_ecc_source_response.dart';
import 'sap_hana_source_response.dart';
import 'sap_odp_source_response.dart';
import 'sap_open_hub_source_response.dart';
import 'sap_table_source_response.dart';
import 'service_now_source_response.dart';
import 'service_now_v2_source_response.dart';
import 'share_point_online_list_source_response.dart';
import 'shopify_source_response.dart';
import 'skip_error_file_response.dart';
import 'snowflake_sink_response.dart';
import 'snowflake_source_response.dart';
import 'snowflake_v2_sink_response.dart';
import 'snowflake_v2_source_response.dart';
import 'spark_source_response.dart';
import 'sql_dwsink_response.dart';
import 'sql_dwsource_response.dart';
import 'sql_misink_response.dart';
import 'sql_misource_response.dart';
import 'sql_server_sink_response.dart';
import 'sql_server_source_response.dart';
import 'sql_sink_response.dart';
import 'sql_source_response.dart';
import 'square_source_response.dart';
import 'staging_settings_response.dart';
import 'sybase_source_response.dart';
import 'tabular_source_response.dart';
import 'teradata_sink_response.dart';
import 'teradata_source_response.dart';
import 'user_property_response.dart';
import 'vertica_source_response.dart';
import 'warehouse_sink_response.dart';
import 'warehouse_source_response.dart';
import 'web_source_response.dart';
import 'xero_source_response.dart';
import 'xml_source_response.dart';
import 'zoho_source_response.dart';

/// Copy activity.
class const CopyActivityResponse({
  /// Maximum number of data integration units that can be used to perform this data movement. Type: integer (or Expression with resultType integer), minimum: 0.
  final pulumi.Input<dynamic>? dataIntegrationUnits,

  /// Activity depends on condition.
  final pulumi.Input<List<ActivityDependencyResponse>?>? dependsOn,

  /// Activity description.
  final pulumi.Input<String?>? description,

  /// Whether to skip incompatible row. Default value is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? enableSkipIncompatibleRow,

  /// Specifies whether to copy data via an interim staging. Default value is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? enableStaging,

  /// List of inputs for the activity.
  final pulumi.Input<List<DatasetReferenceResponse>?>? inputs,

  /// Linked service reference.
  final pulumi.Input<LinkedServiceReferenceResponse?>? linkedServiceName,

  /// Log settings customer needs provide when enabling log.
  final pulumi.Input<LogSettingsResponse?>? logSettings,

  /// (Deprecated. Please use LogSettings) Log storage settings customer need to provide when enabling session log.
  final pulumi.Input<LogStorageSettingsResponse?>? logStorageSettings,

  /// Activity name.
  required final pulumi.Input<String> name,

  /// Status result of the activity when the state is set to Inactive. This is an optional property and if not provided when the activity is inactive, the status will be Succeeded by default.
  final pulumi.Input<String?>? onInactiveMarkAs,

  /// List of outputs for the activity.
  final pulumi.Input<List<DatasetReferenceResponse>?>? outputs,

  /// Maximum number of concurrent sessions opened on the source or sink to avoid overloading the data store. Type: integer (or Expression with resultType integer), minimum: 0.
  final pulumi.Input<dynamic>? parallelCopies,

  /// Activity policy.
  final pulumi.Input<ActivityPolicyResponse?>? policy,

  /// Preserve rules.
  final pulumi.Input<List<dynamic>?>? preserve,

  /// Preserve Rules.
  final pulumi.Input<List<dynamic>?>? preserveRules,

  /// Redirect incompatible row settings when EnableSkipIncompatibleRow is true.
  final pulumi.Input<RedirectIncompatibleRowSettingsResponse?>?
  redirectIncompatibleRowSettings,

  /// Copy activity sink.
  required final pulumi.Input<dynamic> sink,

  /// Specify the fault tolerance for data consistency.
  final pulumi.Input<SkipErrorFileResponse?>? skipErrorFile,

  /// Copy activity source.
  required final pulumi.Input<dynamic> source,

  /// Specifies interim staging settings when EnableStaging is true.
  final pulumi.Input<StagingSettingsResponse?>? stagingSettings,

  /// Activity state. This is an optional property and if not provided, the state will be Active by default.
  final pulumi.Input<String?>? state,

  /// Copy activity translator. If not specified, tabular translator is used.
  final pulumi.Input<dynamic>? translator,

  /// Type of activity.
  /// Expected value is 'Copy'.
  required final pulumi.Input<String> type,

  /// Activity user properties.
  final pulumi.Input<List<UserPropertyResponse>?>? userProperties,

  /// Whether to enable Data Consistency validation. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? validateDataConsistency,
}) {
  /// Typed view of [sink].
  pulumi.Output<CopyActivityResponseSinkUnion> get sinkValue =>
      pulumi.decodeUnionInput<CopyActivityResponseSinkUnion>(
        sink,
        CopyActivityResponseSinkUnion.fromValue,
      );

  /// Typed view of [source].
  pulumi.Output<CopyActivityResponseSourceUnion> get sourceValue =>
      pulumi.decodeUnionInput<CopyActivityResponseSourceUnion>(
        source,
        CopyActivityResponseSourceUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataIntegrationUnits': ?dataIntegrationUnits,
      'dependsOn':
          ?pulumi.Input.mapOptionalInputValue<
            List<ActivityDependencyResponse>,
            List<Map<String, dynamic>>
          >(
            dependsOn,
            (value) =>
                pulumi.Input.encodeList<
                  ActivityDependencyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'enableSkipIncompatibleRow': ?enableSkipIncompatibleRow,
      'enableStaging': ?enableStaging,
      'inputs':
          ?pulumi.Input.mapOptionalInputValue<
            List<DatasetReferenceResponse>,
            List<Map<String, dynamic>>
          >(
            inputs,
            (value) =>
                pulumi.Input.encodeList<
                  DatasetReferenceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'linkedServiceName':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceReferenceResponse,
            Map<String, dynamic>
          >(linkedServiceName, (value) => value.toMap()),
      'logSettings':
          ?pulumi.Input.mapOptionalInputValue<
            LogSettingsResponse,
            Map<String, dynamic>
          >(logSettings, (value) => value.toMap()),
      'logStorageSettings':
          ?pulumi.Input.mapOptionalInputValue<
            LogStorageSettingsResponse,
            Map<String, dynamic>
          >(logStorageSettings, (value) => value.toMap()),
      'name': name,
      'onInactiveMarkAs': ?onInactiveMarkAs,
      'outputs':
          ?pulumi.Input.mapOptionalInputValue<
            List<DatasetReferenceResponse>,
            List<Map<String, dynamic>>
          >(
            outputs,
            (value) =>
                pulumi.Input.encodeList<
                  DatasetReferenceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'parallelCopies': ?parallelCopies,
      'policy':
          ?pulumi.Input.mapOptionalInputValue<
            ActivityPolicyResponse,
            Map<String, dynamic>
          >(policy, (value) => value.toMap()),
      'preserve': ?preserve,
      'preserveRules': ?preserveRules,
      'redirectIncompatibleRowSettings':
          ?pulumi.Input.mapOptionalInputValue<
            RedirectIncompatibleRowSettingsResponse,
            Map<String, dynamic>
          >(redirectIncompatibleRowSettings, (value) => value.toMap()),
      'sink': sink,
      'skipErrorFile':
          ?pulumi.Input.mapOptionalInputValue<
            SkipErrorFileResponse,
            Map<String, dynamic>
          >(skipErrorFile, (value) => value.toMap()),
      'source': source,
      'stagingSettings':
          ?pulumi.Input.mapOptionalInputValue<
            StagingSettingsResponse,
            Map<String, dynamic>
          >(stagingSettings, (value) => value.toMap()),
      'state': ?state,
      'translator': ?translator,
      'type': type,
      'userProperties':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserPropertyResponse>,
            List<Map<String, dynamic>>
          >(
            userProperties,
            (value) =>
                pulumi.Input.encodeList<
                  UserPropertyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'validateDataConsistency': ?validateDataConsistency,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataIntegrationUnits: pulumi.decodeOptionalInput(
        map['dataIntegrationUnits'],
        (value) => value,
      ),
      dependsOn: pulumi.decodeOptionalInput(
        map['dependsOn'],
        (value) =>
            pulumi.decodeObjectList(value, ActivityDependencyResponse.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enableSkipIncompatibleRow: pulumi.decodeOptionalInput(
        map['enableSkipIncompatibleRow'],
        (value) => value,
      ),
      enableStaging: pulumi.decodeOptionalInput(
        map['enableStaging'],
        (value) => value,
      ),
      inputs: pulumi.decodeOptionalInput(
        map['inputs'],
        (value) =>
            pulumi.decodeObjectList(value, DatasetReferenceResponse.fromMap),
      ),
      linkedServiceName: pulumi.decodeOptionalObjectInput(
        map['linkedServiceName'],
        LinkedServiceReferenceResponse.fromMap,
      ),
      logSettings: pulumi.decodeOptionalObjectInput(
        map['logSettings'],
        LogSettingsResponse.fromMap,
      ),
      logStorageSettings: pulumi.decodeOptionalObjectInput(
        map['logStorageSettings'],
        LogStorageSettingsResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      onInactiveMarkAs: pulumi.decodeOptionalInput(
        map['onInactiveMarkAs'],
        pulumi.decodeString,
      ),
      outputs: pulumi.decodeOptionalInput(
        map['outputs'],
        (value) =>
            pulumi.decodeObjectList(value, DatasetReferenceResponse.fromMap),
      ),
      parallelCopies: pulumi.decodeOptionalInput(
        map['parallelCopies'],
        (value) => value,
      ),
      policy: pulumi.decodeOptionalObjectInput(
        map['policy'],
        ActivityPolicyResponse.fromMap,
      ),
      preserve: pulumi.decodeOptionalInput(
        map['preserve'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      preserveRules: pulumi.decodeOptionalInput(
        map['preserveRules'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      redirectIncompatibleRowSettings: pulumi.decodeOptionalObjectInput(
        map['redirectIncompatibleRowSettings'],
        RedirectIncompatibleRowSettingsResponse.fromMap,
      ),
      sink: pulumi.decodeInput(map['sink'], (value) => value),
      skipErrorFile: pulumi.decodeOptionalObjectInput(
        map['skipErrorFile'],
        SkipErrorFileResponse.fromMap,
      ),
      source: pulumi.decodeInput(map['source'], (value) => value),
      stagingSettings: pulumi.decodeOptionalObjectInput(
        map['stagingSettings'],
        StagingSettingsResponse.fromMap,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      translator: pulumi.decodeOptionalInput(
        map['translator'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userProperties: pulumi.decodeOptionalInput(
        map['userProperties'],
        (value) => pulumi.decodeObjectList(value, UserPropertyResponse.fromMap),
      ),
      validateDataConsistency: pulumi.decodeOptionalInput(
        map['validateDataConsistency'],
        (value) => value,
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class CopyActivityResponseSinkUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    CopyActivityResponseSinkUnion item => item,
    AvroSinkResponse item => CopyActivityResponseSinkUnionAsAvroSinkResponse(
      item,
    ),
    AzureBlobFSSinkResponse item =>
      CopyActivityResponseSinkUnionAsAzureBlobFSSinkResponse(item),
    AzureDataExplorerSinkResponse item =>
      CopyActivityResponseSinkUnionAsAzureDataExplorerSinkResponse(item),
    AzureDataLakeStoreSinkResponse item =>
      CopyActivityResponseSinkUnionAsAzureDataLakeStoreSinkResponse(item),
    AzureDatabricksDeltaLakeSinkResponse item =>
      CopyActivityResponseSinkUnionAsAzureDatabricksDeltaLakeSinkResponse(item),
    AzureMySqlSinkResponse item =>
      CopyActivityResponseSinkUnionAsAzureMySqlSinkResponse(item),
    AzurePostgreSqlSinkResponse item =>
      CopyActivityResponseSinkUnionAsAzurePostgreSqlSinkResponse(item),
    AzureQueueSinkResponse item =>
      CopyActivityResponseSinkUnionAsAzureQueueSinkResponse(item),
    AzureSearchIndexSinkResponse item =>
      CopyActivityResponseSinkUnionAsAzureSearchIndexSinkResponse(item),
    AzureSqlSinkResponse item =>
      CopyActivityResponseSinkUnionAsAzureSqlSinkResponse(item),
    AzureTableSinkResponse item =>
      CopyActivityResponseSinkUnionAsAzureTableSinkResponse(item),
    BinarySinkResponse item =>
      CopyActivityResponseSinkUnionAsBinarySinkResponse(item),
    BlobSinkResponse item => CopyActivityResponseSinkUnionAsBlobSinkResponse(
      item,
    ),
    CommonDataServiceForAppsSinkResponse item =>
      CopyActivityResponseSinkUnionAsCommonDataServiceForAppsSinkResponse(item),
    CosmosDbMongoDbApiSinkResponse item =>
      CopyActivityResponseSinkUnionAsCosmosDbMongoDbApiSinkResponse(item),
    CosmosDbSqlApiSinkResponse item =>
      CopyActivityResponseSinkUnionAsCosmosDbSqlApiSinkResponse(item),
    DelimitedTextSinkResponse item =>
      CopyActivityResponseSinkUnionAsDelimitedTextSinkResponse(item),
    DocumentDbCollectionSinkResponse item =>
      CopyActivityResponseSinkUnionAsDocumentDbCollectionSinkResponse(item),
    DynamicsCrmSinkResponse item =>
      CopyActivityResponseSinkUnionAsDynamicsCrmSinkResponse(item),
    DynamicsSinkResponse item =>
      CopyActivityResponseSinkUnionAsDynamicsSinkResponse(item),
    FileSystemSinkResponse item =>
      CopyActivityResponseSinkUnionAsFileSystemSinkResponse(item),
    IcebergSinkResponse item =>
      CopyActivityResponseSinkUnionAsIcebergSinkResponse(item),
    InformixSinkResponse item =>
      CopyActivityResponseSinkUnionAsInformixSinkResponse(item),
    JsonSinkResponse item => CopyActivityResponseSinkUnionAsJsonSinkResponse(
      item,
    ),
    LakeHouseTableSinkResponse item =>
      CopyActivityResponseSinkUnionAsLakeHouseTableSinkResponse(item),
    MicrosoftAccessSinkResponse item =>
      CopyActivityResponseSinkUnionAsMicrosoftAccessSinkResponse(item),
    MongoDbAtlasSinkResponse item =>
      CopyActivityResponseSinkUnionAsMongoDbAtlasSinkResponse(item),
    MongoDbV2SinkResponse item =>
      CopyActivityResponseSinkUnionAsMongoDbV2SinkResponse(item),
    OdbcSinkResponse item => CopyActivityResponseSinkUnionAsOdbcSinkResponse(
      item,
    ),
    OracleSinkResponse item =>
      CopyActivityResponseSinkUnionAsOracleSinkResponse(item),
    OrcSinkResponse item => CopyActivityResponseSinkUnionAsOrcSinkResponse(
      item,
    ),
    ParquetSinkResponse item =>
      CopyActivityResponseSinkUnionAsParquetSinkResponse(item),
    RestSinkResponse item => CopyActivityResponseSinkUnionAsRestSinkResponse(
      item,
    ),
    SalesforceServiceCloudSinkResponse item =>
      CopyActivityResponseSinkUnionAsSalesforceServiceCloudSinkResponse(item),
    SalesforceServiceCloudV2SinkResponse item =>
      CopyActivityResponseSinkUnionAsSalesforceServiceCloudV2SinkResponse(item),
    SalesforceSinkResponse item =>
      CopyActivityResponseSinkUnionAsSalesforceSinkResponse(item),
    SalesforceV2SinkResponse item =>
      CopyActivityResponseSinkUnionAsSalesforceV2SinkResponse(item),
    SapCloudForCustomerSinkResponse item =>
      CopyActivityResponseSinkUnionAsSapCloudForCustomerSinkResponse(item),
    SnowflakeSinkResponse item =>
      CopyActivityResponseSinkUnionAsSnowflakeSinkResponse(item),
    SnowflakeV2SinkResponse item =>
      CopyActivityResponseSinkUnionAsSnowflakeV2SinkResponse(item),
    SqlDWSinkResponse item => CopyActivityResponseSinkUnionAsSqlDWSinkResponse(
      item,
    ),
    SqlMISinkResponse item => CopyActivityResponseSinkUnionAsSqlMISinkResponse(
      item,
    ),
    SqlServerSinkResponse item =>
      CopyActivityResponseSinkUnionAsSqlServerSinkResponse(item),
    SqlSinkResponse item => CopyActivityResponseSinkUnionAsSqlSinkResponse(
      item,
    ),
    TeradataSinkResponse item =>
      CopyActivityResponseSinkUnionAsTeradataSinkResponse(item),
    WarehouseSinkResponse item =>
      CopyActivityResponseSinkUnionAsWarehouseSinkResponse(item),
    Map map => pulumi.decodeObject(map, CopyActivityResponseSinkUnion.fromMap),
    _ => throw FormatException('Invalid CopyActivityResponseSinkUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AvroSink' => CopyActivityResponseSinkUnionAsAvroSinkResponse(
      AvroSinkResponse.fromMap(map),
    ),
    'AzureBlobFSSink' => CopyActivityResponseSinkUnionAsAzureBlobFSSinkResponse(
      AzureBlobFSSinkResponse.fromMap(map),
    ),
    'AzureDataExplorerSink' =>
      CopyActivityResponseSinkUnionAsAzureDataExplorerSinkResponse(
        AzureDataExplorerSinkResponse.fromMap(map),
      ),
    'AzureDataLakeStoreSink' =>
      CopyActivityResponseSinkUnionAsAzureDataLakeStoreSinkResponse(
        AzureDataLakeStoreSinkResponse.fromMap(map),
      ),
    'AzureDatabricksDeltaLakeSink' =>
      CopyActivityResponseSinkUnionAsAzureDatabricksDeltaLakeSinkResponse(
        AzureDatabricksDeltaLakeSinkResponse.fromMap(map),
      ),
    'AzureMySqlSink' => CopyActivityResponseSinkUnionAsAzureMySqlSinkResponse(
      AzureMySqlSinkResponse.fromMap(map),
    ),
    'AzurePostgreSqlSink' =>
      CopyActivityResponseSinkUnionAsAzurePostgreSqlSinkResponse(
        AzurePostgreSqlSinkResponse.fromMap(map),
      ),
    'AzureQueueSink' => CopyActivityResponseSinkUnionAsAzureQueueSinkResponse(
      AzureQueueSinkResponse.fromMap(map),
    ),
    'AzureSearchIndexSink' =>
      CopyActivityResponseSinkUnionAsAzureSearchIndexSinkResponse(
        AzureSearchIndexSinkResponse.fromMap(map),
      ),
    'AzureSqlSink' => CopyActivityResponseSinkUnionAsAzureSqlSinkResponse(
      AzureSqlSinkResponse.fromMap(map),
    ),
    'AzureTableSink' => CopyActivityResponseSinkUnionAsAzureTableSinkResponse(
      AzureTableSinkResponse.fromMap(map),
    ),
    'BinarySink' => CopyActivityResponseSinkUnionAsBinarySinkResponse(
      BinarySinkResponse.fromMap(map),
    ),
    'BlobSink' => CopyActivityResponseSinkUnionAsBlobSinkResponse(
      BlobSinkResponse.fromMap(map),
    ),
    'CommonDataServiceForAppsSink' =>
      CopyActivityResponseSinkUnionAsCommonDataServiceForAppsSinkResponse(
        CommonDataServiceForAppsSinkResponse.fromMap(map),
      ),
    'CosmosDbMongoDbApiSink' =>
      CopyActivityResponseSinkUnionAsCosmosDbMongoDbApiSinkResponse(
        CosmosDbMongoDbApiSinkResponse.fromMap(map),
      ),
    'CosmosDbSqlApiSink' =>
      CopyActivityResponseSinkUnionAsCosmosDbSqlApiSinkResponse(
        CosmosDbSqlApiSinkResponse.fromMap(map),
      ),
    'DelimitedTextSink' =>
      CopyActivityResponseSinkUnionAsDelimitedTextSinkResponse(
        DelimitedTextSinkResponse.fromMap(map),
      ),
    'DocumentDbCollectionSink' =>
      CopyActivityResponseSinkUnionAsDocumentDbCollectionSinkResponse(
        DocumentDbCollectionSinkResponse.fromMap(map),
      ),
    'DynamicsCrmSink' => CopyActivityResponseSinkUnionAsDynamicsCrmSinkResponse(
      DynamicsCrmSinkResponse.fromMap(map),
    ),
    'DynamicsSink' => CopyActivityResponseSinkUnionAsDynamicsSinkResponse(
      DynamicsSinkResponse.fromMap(map),
    ),
    'FileSystemSink' => CopyActivityResponseSinkUnionAsFileSystemSinkResponse(
      FileSystemSinkResponse.fromMap(map),
    ),
    'IcebergSink' => CopyActivityResponseSinkUnionAsIcebergSinkResponse(
      IcebergSinkResponse.fromMap(map),
    ),
    'InformixSink' => CopyActivityResponseSinkUnionAsInformixSinkResponse(
      InformixSinkResponse.fromMap(map),
    ),
    'JsonSink' => CopyActivityResponseSinkUnionAsJsonSinkResponse(
      JsonSinkResponse.fromMap(map),
    ),
    'LakeHouseTableSink' =>
      CopyActivityResponseSinkUnionAsLakeHouseTableSinkResponse(
        LakeHouseTableSinkResponse.fromMap(map),
      ),
    'MicrosoftAccessSink' =>
      CopyActivityResponseSinkUnionAsMicrosoftAccessSinkResponse(
        MicrosoftAccessSinkResponse.fromMap(map),
      ),
    'MongoDbAtlasSink' =>
      CopyActivityResponseSinkUnionAsMongoDbAtlasSinkResponse(
        MongoDbAtlasSinkResponse.fromMap(map),
      ),
    'MongoDbV2Sink' => CopyActivityResponseSinkUnionAsMongoDbV2SinkResponse(
      MongoDbV2SinkResponse.fromMap(map),
    ),
    'OdbcSink' => CopyActivityResponseSinkUnionAsOdbcSinkResponse(
      OdbcSinkResponse.fromMap(map),
    ),
    'OracleSink' => CopyActivityResponseSinkUnionAsOracleSinkResponse(
      OracleSinkResponse.fromMap(map),
    ),
    'OrcSink' => CopyActivityResponseSinkUnionAsOrcSinkResponse(
      OrcSinkResponse.fromMap(map),
    ),
    'ParquetSink' => CopyActivityResponseSinkUnionAsParquetSinkResponse(
      ParquetSinkResponse.fromMap(map),
    ),
    'RestSink' => CopyActivityResponseSinkUnionAsRestSinkResponse(
      RestSinkResponse.fromMap(map),
    ),
    'SalesforceServiceCloudSink' =>
      CopyActivityResponseSinkUnionAsSalesforceServiceCloudSinkResponse(
        SalesforceServiceCloudSinkResponse.fromMap(map),
      ),
    'SalesforceServiceCloudV2Sink' =>
      CopyActivityResponseSinkUnionAsSalesforceServiceCloudV2SinkResponse(
        SalesforceServiceCloudV2SinkResponse.fromMap(map),
      ),
    'SalesforceSink' => CopyActivityResponseSinkUnionAsSalesforceSinkResponse(
      SalesforceSinkResponse.fromMap(map),
    ),
    'SalesforceV2Sink' =>
      CopyActivityResponseSinkUnionAsSalesforceV2SinkResponse(
        SalesforceV2SinkResponse.fromMap(map),
      ),
    'SapCloudForCustomerSink' =>
      CopyActivityResponseSinkUnionAsSapCloudForCustomerSinkResponse(
        SapCloudForCustomerSinkResponse.fromMap(map),
      ),
    'SnowflakeSink' => CopyActivityResponseSinkUnionAsSnowflakeSinkResponse(
      SnowflakeSinkResponse.fromMap(map),
    ),
    'SnowflakeV2Sink' => CopyActivityResponseSinkUnionAsSnowflakeV2SinkResponse(
      SnowflakeV2SinkResponse.fromMap(map),
    ),
    'SqlDWSink' => CopyActivityResponseSinkUnionAsSqlDWSinkResponse(
      SqlDWSinkResponse.fromMap(map),
    ),
    'SqlMISink' => CopyActivityResponseSinkUnionAsSqlMISinkResponse(
      SqlMISinkResponse.fromMap(map),
    ),
    'SqlServerSink' => CopyActivityResponseSinkUnionAsSqlServerSinkResponse(
      SqlServerSinkResponse.fromMap(map),
    ),
    'SqlSink' => CopyActivityResponseSinkUnionAsSqlSinkResponse(
      SqlSinkResponse.fromMap(map),
    ),
    'TeradataSink' => CopyActivityResponseSinkUnionAsTeradataSinkResponse(
      TeradataSinkResponse.fromMap(map),
    ),
    'WarehouseSink' => CopyActivityResponseSinkUnionAsWarehouseSinkResponse(
      WarehouseSinkResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown CopyActivityResponseSinkUnion discriminator',
    ),
  };
}

final class const CopyActivityResponseSinkUnionAsAvroSinkResponse(
  final AvroSinkResponse value,
) extends CopyActivityResponseSinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AvroSink', ...value.toMap()};
}

final class const CopyActivityResponseSinkUnionAsAzureBlobFSSinkResponse(
  final AzureBlobFSSinkResponse value,
) extends CopyActivityResponseSinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureBlobFSSink', ...value.toMap()};
}

final class const CopyActivityResponseSinkUnionAsAzureDataExplorerSinkResponse(
  final AzureDataExplorerSinkResponse value,
) extends CopyActivityResponseSinkUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataExplorerSink',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSinkUnionAsAzureDataLakeStoreSinkResponse(
  final AzureDataLakeStoreSinkResponse value,
) extends CopyActivityResponseSinkUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataLakeStoreSink',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSinkUnionAsAzureDatabricksDeltaLakeSinkResponse(
  final AzureDatabricksDeltaLakeSinkResponse value,
) extends CopyActivityResponseSinkUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDatabricksDeltaLakeSink',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSinkUnionAsAzureMySqlSinkResponse(
  final AzureMySqlSinkResponse value,
) extends CopyActivityResponseSinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureMySqlSink', ...value.toMap()};
}

final class const CopyActivityResponseSinkUnionAsAzurePostgreSqlSinkResponse(
  final AzurePostgreSqlSinkResponse value,
) extends CopyActivityResponseSinkUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzurePostgreSqlSink',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSinkUnionAsAzureQueueSinkResponse(
  final AzureQueueSinkResponse value,
) extends CopyActivityResponseSinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureQueueSink', ...value.toMap()};
}

final class const CopyActivityResponseSinkUnionAsAzureSearchIndexSinkResponse(
  final AzureSearchIndexSinkResponse value,
) extends CopyActivityResponseSinkUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureSearchIndexSink',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSinkUnionAsAzureSqlSinkResponse(
  final AzureSqlSinkResponse value,
) extends CopyActivityResponseSinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureSqlSink', ...value.toMap()};
}

final class const CopyActivityResponseSinkUnionAsAzureTableSinkResponse(
  final AzureTableSinkResponse value,
) extends CopyActivityResponseSinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureTableSink', ...value.toMap()};
}

final class const CopyActivityResponseSinkUnionAsBinarySinkResponse(
  final BinarySinkResponse value,
) extends CopyActivityResponseSinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'BinarySink', ...value.toMap()};
}

final class const CopyActivityResponseSinkUnionAsBlobSinkResponse(
  final BlobSinkResponse value,
) extends CopyActivityResponseSinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'BlobSink', ...value.toMap()};
}

final class const CopyActivityResponseSinkUnionAsCommonDataServiceForAppsSinkResponse(
  final CommonDataServiceForAppsSinkResponse value,
) extends CopyActivityResponseSinkUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'CommonDataServiceForAppsSink',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSinkUnionAsCosmosDbMongoDbApiSinkResponse(
  final CosmosDbMongoDbApiSinkResponse value,
) extends CopyActivityResponseSinkUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'CosmosDbMongoDbApiSink',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSinkUnionAsCosmosDbSqlApiSinkResponse(
  final CosmosDbSqlApiSinkResponse value,
) extends CopyActivityResponseSinkUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'CosmosDbSqlApiSink',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSinkUnionAsDelimitedTextSinkResponse(
  final DelimitedTextSinkResponse value,
) extends CopyActivityResponseSinkUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DelimitedTextSink',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSinkUnionAsDocumentDbCollectionSinkResponse(
  final DocumentDbCollectionSinkResponse value,
) extends CopyActivityResponseSinkUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DocumentDbCollectionSink',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSinkUnionAsDynamicsCrmSinkResponse(
  final DynamicsCrmSinkResponse value,
) extends CopyActivityResponseSinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'DynamicsCrmSink', ...value.toMap()};
}

final class const CopyActivityResponseSinkUnionAsDynamicsSinkResponse(
  final DynamicsSinkResponse value,
) extends CopyActivityResponseSinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'DynamicsSink', ...value.toMap()};
}

final class const CopyActivityResponseSinkUnionAsFileSystemSinkResponse(
  final FileSystemSinkResponse value,
) extends CopyActivityResponseSinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'FileSystemSink', ...value.toMap()};
}

final class const CopyActivityResponseSinkUnionAsIcebergSinkResponse(
  final IcebergSinkResponse value,
) extends CopyActivityResponseSinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'IcebergSink', ...value.toMap()};
}

final class const CopyActivityResponseSinkUnionAsInformixSinkResponse(
  final InformixSinkResponse value,
) extends CopyActivityResponseSinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'InformixSink', ...value.toMap()};
}

final class const CopyActivityResponseSinkUnionAsJsonSinkResponse(
  final JsonSinkResponse value,
) extends CopyActivityResponseSinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'JsonSink', ...value.toMap()};
}

final class const CopyActivityResponseSinkUnionAsLakeHouseTableSinkResponse(
  final LakeHouseTableSinkResponse value,
) extends CopyActivityResponseSinkUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'LakeHouseTableSink',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSinkUnionAsMicrosoftAccessSinkResponse(
  final MicrosoftAccessSinkResponse value,
) extends CopyActivityResponseSinkUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'MicrosoftAccessSink',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSinkUnionAsMongoDbAtlasSinkResponse(
  final MongoDbAtlasSinkResponse value,
) extends CopyActivityResponseSinkUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'MongoDbAtlasSink',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSinkUnionAsMongoDbV2SinkResponse(
  final MongoDbV2SinkResponse value,
) extends CopyActivityResponseSinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MongoDbV2Sink', ...value.toMap()};
}

final class const CopyActivityResponseSinkUnionAsOdbcSinkResponse(
  final OdbcSinkResponse value,
) extends CopyActivityResponseSinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'OdbcSink', ...value.toMap()};
}

final class const CopyActivityResponseSinkUnionAsOracleSinkResponse(
  final OracleSinkResponse value,
) extends CopyActivityResponseSinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'OracleSink', ...value.toMap()};
}

final class const CopyActivityResponseSinkUnionAsOrcSinkResponse(
  final OrcSinkResponse value,
) extends CopyActivityResponseSinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'OrcSink', ...value.toMap()};
}

final class const CopyActivityResponseSinkUnionAsParquetSinkResponse(
  final ParquetSinkResponse value,
) extends CopyActivityResponseSinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ParquetSink', ...value.toMap()};
}

final class const CopyActivityResponseSinkUnionAsRestSinkResponse(
  final RestSinkResponse value,
) extends CopyActivityResponseSinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'RestSink', ...value.toMap()};
}

final class const CopyActivityResponseSinkUnionAsSalesforceServiceCloudSinkResponse(
  final SalesforceServiceCloudSinkResponse value,
) extends CopyActivityResponseSinkUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SalesforceServiceCloudSink',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSinkUnionAsSalesforceServiceCloudV2SinkResponse(
  final SalesforceServiceCloudV2SinkResponse value,
) extends CopyActivityResponseSinkUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SalesforceServiceCloudV2Sink',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSinkUnionAsSalesforceSinkResponse(
  final SalesforceSinkResponse value,
) extends CopyActivityResponseSinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SalesforceSink', ...value.toMap()};
}

final class const CopyActivityResponseSinkUnionAsSalesforceV2SinkResponse(
  final SalesforceV2SinkResponse value,
) extends CopyActivityResponseSinkUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SalesforceV2Sink',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSinkUnionAsSapCloudForCustomerSinkResponse(
  final SapCloudForCustomerSinkResponse value,
) extends CopyActivityResponseSinkUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SapCloudForCustomerSink',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSinkUnionAsSnowflakeSinkResponse(
  final SnowflakeSinkResponse value,
) extends CopyActivityResponseSinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SnowflakeSink', ...value.toMap()};
}

final class const CopyActivityResponseSinkUnionAsSnowflakeV2SinkResponse(
  final SnowflakeV2SinkResponse value,
) extends CopyActivityResponseSinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SnowflakeV2Sink', ...value.toMap()};
}

final class const CopyActivityResponseSinkUnionAsSqlDWSinkResponse(
  final SqlDWSinkResponse value,
) extends CopyActivityResponseSinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SqlDWSink', ...value.toMap()};
}

final class const CopyActivityResponseSinkUnionAsSqlMISinkResponse(
  final SqlMISinkResponse value,
) extends CopyActivityResponseSinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SqlMISink', ...value.toMap()};
}

final class const CopyActivityResponseSinkUnionAsSqlServerSinkResponse(
  final SqlServerSinkResponse value,
) extends CopyActivityResponseSinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SqlServerSink', ...value.toMap()};
}

final class const CopyActivityResponseSinkUnionAsSqlSinkResponse(
  final SqlSinkResponse value,
) extends CopyActivityResponseSinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SqlSink', ...value.toMap()};
}

final class const CopyActivityResponseSinkUnionAsTeradataSinkResponse(
  final TeradataSinkResponse value,
) extends CopyActivityResponseSinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'TeradataSink', ...value.toMap()};
}

final class const CopyActivityResponseSinkUnionAsWarehouseSinkResponse(
  final WarehouseSinkResponse value,
) extends CopyActivityResponseSinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'WarehouseSink', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class CopyActivityResponseSourceUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    CopyActivityResponseSourceUnion item => item,
    AmazonMWSSourceResponse item =>
      CopyActivityResponseSourceUnionAsAmazonMWSSourceResponse(item),
    AmazonRdsForOracleSourceResponse item =>
      CopyActivityResponseSourceUnionAsAmazonRdsForOracleSourceResponse(item),
    AmazonRdsForSqlServerSourceResponse item =>
      CopyActivityResponseSourceUnionAsAmazonRdsForSqlServerSourceResponse(
        item,
      ),
    AmazonRedshiftSourceResponse item =>
      CopyActivityResponseSourceUnionAsAmazonRedshiftSourceResponse(item),
    AvroSourceResponse item =>
      CopyActivityResponseSourceUnionAsAvroSourceResponse(item),
    AzureBlobFSSourceResponse item =>
      CopyActivityResponseSourceUnionAsAzureBlobFSSourceResponse(item),
    AzureDataExplorerSourceResponse item =>
      CopyActivityResponseSourceUnionAsAzureDataExplorerSourceResponse(item),
    AzureDataLakeStoreSourceResponse item =>
      CopyActivityResponseSourceUnionAsAzureDataLakeStoreSourceResponse(item),
    AzureDatabricksDeltaLakeSourceResponse item =>
      CopyActivityResponseSourceUnionAsAzureDatabricksDeltaLakeSourceResponse(
        item,
      ),
    AzureMariaDBSourceResponse item =>
      CopyActivityResponseSourceUnionAsAzureMariaDBSourceResponse(item),
    AzureMySqlSourceResponse item =>
      CopyActivityResponseSourceUnionAsAzureMySqlSourceResponse(item),
    AzurePostgreSqlSourceResponse item =>
      CopyActivityResponseSourceUnionAsAzurePostgreSqlSourceResponse(item),
    AzureSqlSourceResponse item =>
      CopyActivityResponseSourceUnionAsAzureSqlSourceResponse(item),
    AzureTableSourceResponse item =>
      CopyActivityResponseSourceUnionAsAzureTableSourceResponse(item),
    BinarySourceResponse item =>
      CopyActivityResponseSourceUnionAsBinarySourceResponse(item),
    BlobSourceResponse item =>
      CopyActivityResponseSourceUnionAsBlobSourceResponse(item),
    CassandraSourceResponse item =>
      CopyActivityResponseSourceUnionAsCassandraSourceResponse(item),
    CommonDataServiceForAppsSourceResponse item =>
      CopyActivityResponseSourceUnionAsCommonDataServiceForAppsSourceResponse(
        item,
      ),
    ConcurSourceResponse item =>
      CopyActivityResponseSourceUnionAsConcurSourceResponse(item),
    CosmosDbMongoDbApiSourceResponse item =>
      CopyActivityResponseSourceUnionAsCosmosDbMongoDbApiSourceResponse(item),
    CosmosDbSqlApiSourceResponse item =>
      CopyActivityResponseSourceUnionAsCosmosDbSqlApiSourceResponse(item),
    CouchbaseSourceResponse item =>
      CopyActivityResponseSourceUnionAsCouchbaseSourceResponse(item),
    Db2SourceResponse item =>
      CopyActivityResponseSourceUnionAsDb2SourceResponse(item),
    DelimitedTextSourceResponse item =>
      CopyActivityResponseSourceUnionAsDelimitedTextSourceResponse(item),
    DocumentDbCollectionSourceResponse item =>
      CopyActivityResponseSourceUnionAsDocumentDbCollectionSourceResponse(item),
    DrillSourceResponse item =>
      CopyActivityResponseSourceUnionAsDrillSourceResponse(item),
    DynamicsAXSourceResponse item =>
      CopyActivityResponseSourceUnionAsDynamicsAXSourceResponse(item),
    DynamicsCrmSourceResponse item =>
      CopyActivityResponseSourceUnionAsDynamicsCrmSourceResponse(item),
    DynamicsSourceResponse item =>
      CopyActivityResponseSourceUnionAsDynamicsSourceResponse(item),
    EloquaSourceResponse item =>
      CopyActivityResponseSourceUnionAsEloquaSourceResponse(item),
    ExcelSourceResponse item =>
      CopyActivityResponseSourceUnionAsExcelSourceResponse(item),
    FileSystemSourceResponse item =>
      CopyActivityResponseSourceUnionAsFileSystemSourceResponse(item),
    GoogleAdWordsSourceResponse item =>
      CopyActivityResponseSourceUnionAsGoogleAdWordsSourceResponse(item),
    GoogleBigQuerySourceResponse item =>
      CopyActivityResponseSourceUnionAsGoogleBigQuerySourceResponse(item),
    GoogleBigQueryV2SourceResponse item =>
      CopyActivityResponseSourceUnionAsGoogleBigQueryV2SourceResponse(item),
    GreenplumSourceResponse item =>
      CopyActivityResponseSourceUnionAsGreenplumSourceResponse(item),
    HBaseSourceResponse item =>
      CopyActivityResponseSourceUnionAsHBaseSourceResponse(item),
    HdfsSourceResponse item =>
      CopyActivityResponseSourceUnionAsHdfsSourceResponse(item),
    HiveSourceResponse item =>
      CopyActivityResponseSourceUnionAsHiveSourceResponse(item),
    HttpSourceResponse item =>
      CopyActivityResponseSourceUnionAsHttpSourceResponse(item),
    HubspotSourceResponse item =>
      CopyActivityResponseSourceUnionAsHubspotSourceResponse(item),
    ImpalaSourceResponse item =>
      CopyActivityResponseSourceUnionAsImpalaSourceResponse(item),
    InformixSourceResponse item =>
      CopyActivityResponseSourceUnionAsInformixSourceResponse(item),
    JiraSourceResponse item =>
      CopyActivityResponseSourceUnionAsJiraSourceResponse(item),
    JsonSourceResponse item =>
      CopyActivityResponseSourceUnionAsJsonSourceResponse(item),
    LakeHouseTableSourceResponse item =>
      CopyActivityResponseSourceUnionAsLakeHouseTableSourceResponse(item),
    MagentoSourceResponse item =>
      CopyActivityResponseSourceUnionAsMagentoSourceResponse(item),
    MariaDBSourceResponse item =>
      CopyActivityResponseSourceUnionAsMariaDBSourceResponse(item),
    MarketoSourceResponse item =>
      CopyActivityResponseSourceUnionAsMarketoSourceResponse(item),
    MicrosoftAccessSourceResponse item =>
      CopyActivityResponseSourceUnionAsMicrosoftAccessSourceResponse(item),
    MongoDbAtlasSourceResponse item =>
      CopyActivityResponseSourceUnionAsMongoDbAtlasSourceResponse(item),
    MongoDbSourceResponse item =>
      CopyActivityResponseSourceUnionAsMongoDbSourceResponse(item),
    MongoDbV2SourceResponse item =>
      CopyActivityResponseSourceUnionAsMongoDbV2SourceResponse(item),
    MySqlSourceResponse item =>
      CopyActivityResponseSourceUnionAsMySqlSourceResponse(item),
    NetezzaSourceResponse item =>
      CopyActivityResponseSourceUnionAsNetezzaSourceResponse(item),
    ODataSourceResponse item =>
      CopyActivityResponseSourceUnionAsODataSourceResponse(item),
    OdbcSourceResponse item =>
      CopyActivityResponseSourceUnionAsOdbcSourceResponse(item),
    Office365SourceResponse item =>
      CopyActivityResponseSourceUnionAsOffice365SourceResponse(item),
    OracleServiceCloudSourceResponse item =>
      CopyActivityResponseSourceUnionAsOracleServiceCloudSourceResponse(item),
    OracleSourceResponse item =>
      CopyActivityResponseSourceUnionAsOracleSourceResponse(item),
    OrcSourceResponse item =>
      CopyActivityResponseSourceUnionAsOrcSourceResponse(item),
    ParquetSourceResponse item =>
      CopyActivityResponseSourceUnionAsParquetSourceResponse(item),
    PaypalSourceResponse item =>
      CopyActivityResponseSourceUnionAsPaypalSourceResponse(item),
    PhoenixSourceResponse item =>
      CopyActivityResponseSourceUnionAsPhoenixSourceResponse(item),
    PostgreSqlSourceResponse item =>
      CopyActivityResponseSourceUnionAsPostgreSqlSourceResponse(item),
    PostgreSqlV2SourceResponse item =>
      CopyActivityResponseSourceUnionAsPostgreSqlV2SourceResponse(item),
    PrestoSourceResponse item =>
      CopyActivityResponseSourceUnionAsPrestoSourceResponse(item),
    QuickBooksSourceResponse item =>
      CopyActivityResponseSourceUnionAsQuickBooksSourceResponse(item),
    RelationalSourceResponse item =>
      CopyActivityResponseSourceUnionAsRelationalSourceResponse(item),
    ResponsysSourceResponse item =>
      CopyActivityResponseSourceUnionAsResponsysSourceResponse(item),
    RestSourceResponse item =>
      CopyActivityResponseSourceUnionAsRestSourceResponse(item),
    SalesforceMarketingCloudSourceResponse item =>
      CopyActivityResponseSourceUnionAsSalesforceMarketingCloudSourceResponse(
        item,
      ),
    SalesforceServiceCloudSourceResponse item =>
      CopyActivityResponseSourceUnionAsSalesforceServiceCloudSourceResponse(
        item,
      ),
    SalesforceServiceCloudV2SourceResponse item =>
      CopyActivityResponseSourceUnionAsSalesforceServiceCloudV2SourceResponse(
        item,
      ),
    SalesforceSourceResponse item =>
      CopyActivityResponseSourceUnionAsSalesforceSourceResponse(item),
    SalesforceV2SourceResponse item =>
      CopyActivityResponseSourceUnionAsSalesforceV2SourceResponse(item),
    SapBwSourceResponse item =>
      CopyActivityResponseSourceUnionAsSapBwSourceResponse(item),
    SapCloudForCustomerSourceResponse item =>
      CopyActivityResponseSourceUnionAsSapCloudForCustomerSourceResponse(item),
    SapEccSourceResponse item =>
      CopyActivityResponseSourceUnionAsSapEccSourceResponse(item),
    SapHanaSourceResponse item =>
      CopyActivityResponseSourceUnionAsSapHanaSourceResponse(item),
    SapOdpSourceResponse item =>
      CopyActivityResponseSourceUnionAsSapOdpSourceResponse(item),
    SapOpenHubSourceResponse item =>
      CopyActivityResponseSourceUnionAsSapOpenHubSourceResponse(item),
    SapTableSourceResponse item =>
      CopyActivityResponseSourceUnionAsSapTableSourceResponse(item),
    ServiceNowSourceResponse item =>
      CopyActivityResponseSourceUnionAsServiceNowSourceResponse(item),
    ServiceNowV2SourceResponse item =>
      CopyActivityResponseSourceUnionAsServiceNowV2SourceResponse(item),
    SharePointOnlineListSourceResponse item =>
      CopyActivityResponseSourceUnionAsSharePointOnlineListSourceResponse(item),
    ShopifySourceResponse item =>
      CopyActivityResponseSourceUnionAsShopifySourceResponse(item),
    SnowflakeSourceResponse item =>
      CopyActivityResponseSourceUnionAsSnowflakeSourceResponse(item),
    SnowflakeV2SourceResponse item =>
      CopyActivityResponseSourceUnionAsSnowflakeV2SourceResponse(item),
    SparkSourceResponse item =>
      CopyActivityResponseSourceUnionAsSparkSourceResponse(item),
    SqlDWSourceResponse item =>
      CopyActivityResponseSourceUnionAsSqlDWSourceResponse(item),
    SqlMISourceResponse item =>
      CopyActivityResponseSourceUnionAsSqlMISourceResponse(item),
    SqlServerSourceResponse item =>
      CopyActivityResponseSourceUnionAsSqlServerSourceResponse(item),
    SqlSourceResponse item =>
      CopyActivityResponseSourceUnionAsSqlSourceResponse(item),
    SquareSourceResponse item =>
      CopyActivityResponseSourceUnionAsSquareSourceResponse(item),
    SybaseSourceResponse item =>
      CopyActivityResponseSourceUnionAsSybaseSourceResponse(item),
    TabularSourceResponse item =>
      CopyActivityResponseSourceUnionAsTabularSourceResponse(item),
    TeradataSourceResponse item =>
      CopyActivityResponseSourceUnionAsTeradataSourceResponse(item),
    VerticaSourceResponse item =>
      CopyActivityResponseSourceUnionAsVerticaSourceResponse(item),
    WarehouseSourceResponse item =>
      CopyActivityResponseSourceUnionAsWarehouseSourceResponse(item),
    WebSourceResponse item =>
      CopyActivityResponseSourceUnionAsWebSourceResponse(item),
    XeroSourceResponse item =>
      CopyActivityResponseSourceUnionAsXeroSourceResponse(item),
    XmlSourceResponse item =>
      CopyActivityResponseSourceUnionAsXmlSourceResponse(item),
    ZohoSourceResponse item =>
      CopyActivityResponseSourceUnionAsZohoSourceResponse(item),
    Map map => pulumi.decodeObject(
      map,
      CopyActivityResponseSourceUnion.fromMap,
    ),
    _ => throw FormatException('Invalid CopyActivityResponseSourceUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AmazonMWSSource' =>
      CopyActivityResponseSourceUnionAsAmazonMWSSourceResponse(
        AmazonMWSSourceResponse.fromMap(map),
      ),
    'AmazonRdsForOracleSource' =>
      CopyActivityResponseSourceUnionAsAmazonRdsForOracleSourceResponse(
        AmazonRdsForOracleSourceResponse.fromMap(map),
      ),
    'AmazonRdsForSqlServerSource' =>
      CopyActivityResponseSourceUnionAsAmazonRdsForSqlServerSourceResponse(
        AmazonRdsForSqlServerSourceResponse.fromMap(map),
      ),
    'AmazonRedshiftSource' =>
      CopyActivityResponseSourceUnionAsAmazonRedshiftSourceResponse(
        AmazonRedshiftSourceResponse.fromMap(map),
      ),
    'AvroSource' => CopyActivityResponseSourceUnionAsAvroSourceResponse(
      AvroSourceResponse.fromMap(map),
    ),
    'AzureBlobFSSource' =>
      CopyActivityResponseSourceUnionAsAzureBlobFSSourceResponse(
        AzureBlobFSSourceResponse.fromMap(map),
      ),
    'AzureDataExplorerSource' =>
      CopyActivityResponseSourceUnionAsAzureDataExplorerSourceResponse(
        AzureDataExplorerSourceResponse.fromMap(map),
      ),
    'AzureDataLakeStoreSource' =>
      CopyActivityResponseSourceUnionAsAzureDataLakeStoreSourceResponse(
        AzureDataLakeStoreSourceResponse.fromMap(map),
      ),
    'AzureDatabricksDeltaLakeSource' =>
      CopyActivityResponseSourceUnionAsAzureDatabricksDeltaLakeSourceResponse(
        AzureDatabricksDeltaLakeSourceResponse.fromMap(map),
      ),
    'AzureMariaDBSource' =>
      CopyActivityResponseSourceUnionAsAzureMariaDBSourceResponse(
        AzureMariaDBSourceResponse.fromMap(map),
      ),
    'AzureMySqlSource' =>
      CopyActivityResponseSourceUnionAsAzureMySqlSourceResponse(
        AzureMySqlSourceResponse.fromMap(map),
      ),
    'AzurePostgreSqlSource' =>
      CopyActivityResponseSourceUnionAsAzurePostgreSqlSourceResponse(
        AzurePostgreSqlSourceResponse.fromMap(map),
      ),
    'AzureSqlSource' => CopyActivityResponseSourceUnionAsAzureSqlSourceResponse(
      AzureSqlSourceResponse.fromMap(map),
    ),
    'AzureTableSource' =>
      CopyActivityResponseSourceUnionAsAzureTableSourceResponse(
        AzureTableSourceResponse.fromMap(map),
      ),
    'BinarySource' => CopyActivityResponseSourceUnionAsBinarySourceResponse(
      BinarySourceResponse.fromMap(map),
    ),
    'BlobSource' => CopyActivityResponseSourceUnionAsBlobSourceResponse(
      BlobSourceResponse.fromMap(map),
    ),
    'CassandraSource' =>
      CopyActivityResponseSourceUnionAsCassandraSourceResponse(
        CassandraSourceResponse.fromMap(map),
      ),
    'CommonDataServiceForAppsSource' =>
      CopyActivityResponseSourceUnionAsCommonDataServiceForAppsSourceResponse(
        CommonDataServiceForAppsSourceResponse.fromMap(map),
      ),
    'ConcurSource' => CopyActivityResponseSourceUnionAsConcurSourceResponse(
      ConcurSourceResponse.fromMap(map),
    ),
    'CosmosDbMongoDbApiSource' =>
      CopyActivityResponseSourceUnionAsCosmosDbMongoDbApiSourceResponse(
        CosmosDbMongoDbApiSourceResponse.fromMap(map),
      ),
    'CosmosDbSqlApiSource' =>
      CopyActivityResponseSourceUnionAsCosmosDbSqlApiSourceResponse(
        CosmosDbSqlApiSourceResponse.fromMap(map),
      ),
    'CouchbaseSource' =>
      CopyActivityResponseSourceUnionAsCouchbaseSourceResponse(
        CouchbaseSourceResponse.fromMap(map),
      ),
    'Db2Source' => CopyActivityResponseSourceUnionAsDb2SourceResponse(
      Db2SourceResponse.fromMap(map),
    ),
    'DelimitedTextSource' =>
      CopyActivityResponseSourceUnionAsDelimitedTextSourceResponse(
        DelimitedTextSourceResponse.fromMap(map),
      ),
    'DocumentDbCollectionSource' =>
      CopyActivityResponseSourceUnionAsDocumentDbCollectionSourceResponse(
        DocumentDbCollectionSourceResponse.fromMap(map),
      ),
    'DrillSource' => CopyActivityResponseSourceUnionAsDrillSourceResponse(
      DrillSourceResponse.fromMap(map),
    ),
    'DynamicsAXSource' =>
      CopyActivityResponseSourceUnionAsDynamicsAXSourceResponse(
        DynamicsAXSourceResponse.fromMap(map),
      ),
    'DynamicsCrmSource' =>
      CopyActivityResponseSourceUnionAsDynamicsCrmSourceResponse(
        DynamicsCrmSourceResponse.fromMap(map),
      ),
    'DynamicsSource' => CopyActivityResponseSourceUnionAsDynamicsSourceResponse(
      DynamicsSourceResponse.fromMap(map),
    ),
    'EloquaSource' => CopyActivityResponseSourceUnionAsEloquaSourceResponse(
      EloquaSourceResponse.fromMap(map),
    ),
    'ExcelSource' => CopyActivityResponseSourceUnionAsExcelSourceResponse(
      ExcelSourceResponse.fromMap(map),
    ),
    'FileSystemSource' =>
      CopyActivityResponseSourceUnionAsFileSystemSourceResponse(
        FileSystemSourceResponse.fromMap(map),
      ),
    'GoogleAdWordsSource' =>
      CopyActivityResponseSourceUnionAsGoogleAdWordsSourceResponse(
        GoogleAdWordsSourceResponse.fromMap(map),
      ),
    'GoogleBigQuerySource' =>
      CopyActivityResponseSourceUnionAsGoogleBigQuerySourceResponse(
        GoogleBigQuerySourceResponse.fromMap(map),
      ),
    'GoogleBigQueryV2Source' =>
      CopyActivityResponseSourceUnionAsGoogleBigQueryV2SourceResponse(
        GoogleBigQueryV2SourceResponse.fromMap(map),
      ),
    'GreenplumSource' =>
      CopyActivityResponseSourceUnionAsGreenplumSourceResponse(
        GreenplumSourceResponse.fromMap(map),
      ),
    'HBaseSource' => CopyActivityResponseSourceUnionAsHBaseSourceResponse(
      HBaseSourceResponse.fromMap(map),
    ),
    'HdfsSource' => CopyActivityResponseSourceUnionAsHdfsSourceResponse(
      HdfsSourceResponse.fromMap(map),
    ),
    'HiveSource' => CopyActivityResponseSourceUnionAsHiveSourceResponse(
      HiveSourceResponse.fromMap(map),
    ),
    'HttpSource' => CopyActivityResponseSourceUnionAsHttpSourceResponse(
      HttpSourceResponse.fromMap(map),
    ),
    'HubspotSource' => CopyActivityResponseSourceUnionAsHubspotSourceResponse(
      HubspotSourceResponse.fromMap(map),
    ),
    'ImpalaSource' => CopyActivityResponseSourceUnionAsImpalaSourceResponse(
      ImpalaSourceResponse.fromMap(map),
    ),
    'InformixSource' => CopyActivityResponseSourceUnionAsInformixSourceResponse(
      InformixSourceResponse.fromMap(map),
    ),
    'JiraSource' => CopyActivityResponseSourceUnionAsJiraSourceResponse(
      JiraSourceResponse.fromMap(map),
    ),
    'JsonSource' => CopyActivityResponseSourceUnionAsJsonSourceResponse(
      JsonSourceResponse.fromMap(map),
    ),
    'LakeHouseTableSource' =>
      CopyActivityResponseSourceUnionAsLakeHouseTableSourceResponse(
        LakeHouseTableSourceResponse.fromMap(map),
      ),
    'MagentoSource' => CopyActivityResponseSourceUnionAsMagentoSourceResponse(
      MagentoSourceResponse.fromMap(map),
    ),
    'MariaDBSource' => CopyActivityResponseSourceUnionAsMariaDBSourceResponse(
      MariaDBSourceResponse.fromMap(map),
    ),
    'MarketoSource' => CopyActivityResponseSourceUnionAsMarketoSourceResponse(
      MarketoSourceResponse.fromMap(map),
    ),
    'MicrosoftAccessSource' =>
      CopyActivityResponseSourceUnionAsMicrosoftAccessSourceResponse(
        MicrosoftAccessSourceResponse.fromMap(map),
      ),
    'MongoDbAtlasSource' =>
      CopyActivityResponseSourceUnionAsMongoDbAtlasSourceResponse(
        MongoDbAtlasSourceResponse.fromMap(map),
      ),
    'MongoDbSource' => CopyActivityResponseSourceUnionAsMongoDbSourceResponse(
      MongoDbSourceResponse.fromMap(map),
    ),
    'MongoDbV2Source' =>
      CopyActivityResponseSourceUnionAsMongoDbV2SourceResponse(
        MongoDbV2SourceResponse.fromMap(map),
      ),
    'MySqlSource' => CopyActivityResponseSourceUnionAsMySqlSourceResponse(
      MySqlSourceResponse.fromMap(map),
    ),
    'NetezzaSource' => CopyActivityResponseSourceUnionAsNetezzaSourceResponse(
      NetezzaSourceResponse.fromMap(map),
    ),
    'ODataSource' => CopyActivityResponseSourceUnionAsODataSourceResponse(
      ODataSourceResponse.fromMap(map),
    ),
    'OdbcSource' => CopyActivityResponseSourceUnionAsOdbcSourceResponse(
      OdbcSourceResponse.fromMap(map),
    ),
    'Office365Source' =>
      CopyActivityResponseSourceUnionAsOffice365SourceResponse(
        Office365SourceResponse.fromMap(map),
      ),
    'OracleServiceCloudSource' =>
      CopyActivityResponseSourceUnionAsOracleServiceCloudSourceResponse(
        OracleServiceCloudSourceResponse.fromMap(map),
      ),
    'OracleSource' => CopyActivityResponseSourceUnionAsOracleSourceResponse(
      OracleSourceResponse.fromMap(map),
    ),
    'OrcSource' => CopyActivityResponseSourceUnionAsOrcSourceResponse(
      OrcSourceResponse.fromMap(map),
    ),
    'ParquetSource' => CopyActivityResponseSourceUnionAsParquetSourceResponse(
      ParquetSourceResponse.fromMap(map),
    ),
    'PaypalSource' => CopyActivityResponseSourceUnionAsPaypalSourceResponse(
      PaypalSourceResponse.fromMap(map),
    ),
    'PhoenixSource' => CopyActivityResponseSourceUnionAsPhoenixSourceResponse(
      PhoenixSourceResponse.fromMap(map),
    ),
    'PostgreSqlSource' =>
      CopyActivityResponseSourceUnionAsPostgreSqlSourceResponse(
        PostgreSqlSourceResponse.fromMap(map),
      ),
    'PostgreSqlV2Source' =>
      CopyActivityResponseSourceUnionAsPostgreSqlV2SourceResponse(
        PostgreSqlV2SourceResponse.fromMap(map),
      ),
    'PrestoSource' => CopyActivityResponseSourceUnionAsPrestoSourceResponse(
      PrestoSourceResponse.fromMap(map),
    ),
    'QuickBooksSource' =>
      CopyActivityResponseSourceUnionAsQuickBooksSourceResponse(
        QuickBooksSourceResponse.fromMap(map),
      ),
    'RelationalSource' =>
      CopyActivityResponseSourceUnionAsRelationalSourceResponse(
        RelationalSourceResponse.fromMap(map),
      ),
    'ResponsysSource' =>
      CopyActivityResponseSourceUnionAsResponsysSourceResponse(
        ResponsysSourceResponse.fromMap(map),
      ),
    'RestSource' => CopyActivityResponseSourceUnionAsRestSourceResponse(
      RestSourceResponse.fromMap(map),
    ),
    'SalesforceMarketingCloudSource' =>
      CopyActivityResponseSourceUnionAsSalesforceMarketingCloudSourceResponse(
        SalesforceMarketingCloudSourceResponse.fromMap(map),
      ),
    'SalesforceServiceCloudSource' =>
      CopyActivityResponseSourceUnionAsSalesforceServiceCloudSourceResponse(
        SalesforceServiceCloudSourceResponse.fromMap(map),
      ),
    'SalesforceServiceCloudV2Source' =>
      CopyActivityResponseSourceUnionAsSalesforceServiceCloudV2SourceResponse(
        SalesforceServiceCloudV2SourceResponse.fromMap(map),
      ),
    'SalesforceSource' =>
      CopyActivityResponseSourceUnionAsSalesforceSourceResponse(
        SalesforceSourceResponse.fromMap(map),
      ),
    'SalesforceV2Source' =>
      CopyActivityResponseSourceUnionAsSalesforceV2SourceResponse(
        SalesforceV2SourceResponse.fromMap(map),
      ),
    'SapBwSource' => CopyActivityResponseSourceUnionAsSapBwSourceResponse(
      SapBwSourceResponse.fromMap(map),
    ),
    'SapCloudForCustomerSource' =>
      CopyActivityResponseSourceUnionAsSapCloudForCustomerSourceResponse(
        SapCloudForCustomerSourceResponse.fromMap(map),
      ),
    'SapEccSource' => CopyActivityResponseSourceUnionAsSapEccSourceResponse(
      SapEccSourceResponse.fromMap(map),
    ),
    'SapHanaSource' => CopyActivityResponseSourceUnionAsSapHanaSourceResponse(
      SapHanaSourceResponse.fromMap(map),
    ),
    'SapOdpSource' => CopyActivityResponseSourceUnionAsSapOdpSourceResponse(
      SapOdpSourceResponse.fromMap(map),
    ),
    'SapOpenHubSource' =>
      CopyActivityResponseSourceUnionAsSapOpenHubSourceResponse(
        SapOpenHubSourceResponse.fromMap(map),
      ),
    'SapTableSource' => CopyActivityResponseSourceUnionAsSapTableSourceResponse(
      SapTableSourceResponse.fromMap(map),
    ),
    'ServiceNowSource' =>
      CopyActivityResponseSourceUnionAsServiceNowSourceResponse(
        ServiceNowSourceResponse.fromMap(map),
      ),
    'ServiceNowV2Source' =>
      CopyActivityResponseSourceUnionAsServiceNowV2SourceResponse(
        ServiceNowV2SourceResponse.fromMap(map),
      ),
    'SharePointOnlineListSource' =>
      CopyActivityResponseSourceUnionAsSharePointOnlineListSourceResponse(
        SharePointOnlineListSourceResponse.fromMap(map),
      ),
    'ShopifySource' => CopyActivityResponseSourceUnionAsShopifySourceResponse(
      ShopifySourceResponse.fromMap(map),
    ),
    'SnowflakeSource' =>
      CopyActivityResponseSourceUnionAsSnowflakeSourceResponse(
        SnowflakeSourceResponse.fromMap(map),
      ),
    'SnowflakeV2Source' =>
      CopyActivityResponseSourceUnionAsSnowflakeV2SourceResponse(
        SnowflakeV2SourceResponse.fromMap(map),
      ),
    'SparkSource' => CopyActivityResponseSourceUnionAsSparkSourceResponse(
      SparkSourceResponse.fromMap(map),
    ),
    'SqlDWSource' => CopyActivityResponseSourceUnionAsSqlDWSourceResponse(
      SqlDWSourceResponse.fromMap(map),
    ),
    'SqlMISource' => CopyActivityResponseSourceUnionAsSqlMISourceResponse(
      SqlMISourceResponse.fromMap(map),
    ),
    'SqlServerSource' =>
      CopyActivityResponseSourceUnionAsSqlServerSourceResponse(
        SqlServerSourceResponse.fromMap(map),
      ),
    'SqlSource' => CopyActivityResponseSourceUnionAsSqlSourceResponse(
      SqlSourceResponse.fromMap(map),
    ),
    'SquareSource' => CopyActivityResponseSourceUnionAsSquareSourceResponse(
      SquareSourceResponse.fromMap(map),
    ),
    'SybaseSource' => CopyActivityResponseSourceUnionAsSybaseSourceResponse(
      SybaseSourceResponse.fromMap(map),
    ),
    'TabularSource' => CopyActivityResponseSourceUnionAsTabularSourceResponse(
      TabularSourceResponse.fromMap(map),
    ),
    'TeradataSource' => CopyActivityResponseSourceUnionAsTeradataSourceResponse(
      TeradataSourceResponse.fromMap(map),
    ),
    'VerticaSource' => CopyActivityResponseSourceUnionAsVerticaSourceResponse(
      VerticaSourceResponse.fromMap(map),
    ),
    'WarehouseSource' =>
      CopyActivityResponseSourceUnionAsWarehouseSourceResponse(
        WarehouseSourceResponse.fromMap(map),
      ),
    'WebSource' => CopyActivityResponseSourceUnionAsWebSourceResponse(
      WebSourceResponse.fromMap(map),
    ),
    'XeroSource' => CopyActivityResponseSourceUnionAsXeroSourceResponse(
      XeroSourceResponse.fromMap(map),
    ),
    'XmlSource' => CopyActivityResponseSourceUnionAsXmlSourceResponse(
      XmlSourceResponse.fromMap(map),
    ),
    'ZohoSource' => CopyActivityResponseSourceUnionAsZohoSourceResponse(
      ZohoSourceResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown CopyActivityResponseSourceUnion discriminator',
    ),
  };
}

final class const CopyActivityResponseSourceUnionAsAmazonMWSSourceResponse(
  final AmazonMWSSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AmazonMWSSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsAmazonRdsForOracleSourceResponse(
  final AmazonRdsForOracleSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonRdsForOracleSource',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSourceUnionAsAmazonRdsForSqlServerSourceResponse(
  final AmazonRdsForSqlServerSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonRdsForSqlServerSource',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSourceUnionAsAmazonRedshiftSourceResponse(
  final AmazonRedshiftSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonRedshiftSource',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSourceUnionAsAvroSourceResponse(
  final AvroSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AvroSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsAzureBlobFSSourceResponse(
  final AzureBlobFSSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobFSSource',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSourceUnionAsAzureDataExplorerSourceResponse(
  final AzureDataExplorerSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataExplorerSource',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSourceUnionAsAzureDataLakeStoreSourceResponse(
  final AzureDataLakeStoreSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataLakeStoreSource',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSourceUnionAsAzureDatabricksDeltaLakeSourceResponse(
  final AzureDatabricksDeltaLakeSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDatabricksDeltaLakeSource',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSourceUnionAsAzureMariaDBSourceResponse(
  final AzureMariaDBSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMariaDBSource',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSourceUnionAsAzureMySqlSourceResponse(
  final AzureMySqlSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMySqlSource',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSourceUnionAsAzurePostgreSqlSourceResponse(
  final AzurePostgreSqlSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzurePostgreSqlSource',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSourceUnionAsAzureSqlSourceResponse(
  final AzureSqlSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureSqlSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsAzureTableSourceResponse(
  final AzureTableSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureTableSource',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSourceUnionAsBinarySourceResponse(
  final BinarySourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'BinarySource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsBlobSourceResponse(
  final BlobSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'BlobSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsCassandraSourceResponse(
  final CassandraSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'CassandraSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsCommonDataServiceForAppsSourceResponse(
  final CommonDataServiceForAppsSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'CommonDataServiceForAppsSource',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSourceUnionAsConcurSourceResponse(
  final ConcurSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ConcurSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsCosmosDbMongoDbApiSourceResponse(
  final CosmosDbMongoDbApiSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'CosmosDbMongoDbApiSource',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSourceUnionAsCosmosDbSqlApiSourceResponse(
  final CosmosDbSqlApiSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'CosmosDbSqlApiSource',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSourceUnionAsCouchbaseSourceResponse(
  final CouchbaseSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'CouchbaseSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsDb2SourceResponse(
  final Db2SourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Db2Source', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsDelimitedTextSourceResponse(
  final DelimitedTextSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DelimitedTextSource',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSourceUnionAsDocumentDbCollectionSourceResponse(
  final DocumentDbCollectionSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DocumentDbCollectionSource',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSourceUnionAsDrillSourceResponse(
  final DrillSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'DrillSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsDynamicsAXSourceResponse(
  final DynamicsAXSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DynamicsAXSource',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSourceUnionAsDynamicsCrmSourceResponse(
  final DynamicsCrmSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DynamicsCrmSource',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSourceUnionAsDynamicsSourceResponse(
  final DynamicsSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'DynamicsSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsEloquaSourceResponse(
  final EloquaSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'EloquaSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsExcelSourceResponse(
  final ExcelSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ExcelSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsFileSystemSourceResponse(
  final FileSystemSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FileSystemSource',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSourceUnionAsGoogleAdWordsSourceResponse(
  final GoogleAdWordsSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GoogleAdWordsSource',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSourceUnionAsGoogleBigQuerySourceResponse(
  final GoogleBigQuerySourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GoogleBigQuerySource',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSourceUnionAsGoogleBigQueryV2SourceResponse(
  final GoogleBigQueryV2SourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GoogleBigQueryV2Source',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSourceUnionAsGreenplumSourceResponse(
  final GreenplumSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'GreenplumSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsHBaseSourceResponse(
  final HBaseSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HBaseSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsHdfsSourceResponse(
  final HdfsSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HdfsSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsHiveSourceResponse(
  final HiveSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HiveSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsHttpSourceResponse(
  final HttpSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HttpSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsHubspotSourceResponse(
  final HubspotSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HubspotSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsImpalaSourceResponse(
  final ImpalaSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ImpalaSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsInformixSourceResponse(
  final InformixSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'InformixSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsJiraSourceResponse(
  final JiraSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'JiraSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsJsonSourceResponse(
  final JsonSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'JsonSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsLakeHouseTableSourceResponse(
  final LakeHouseTableSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'LakeHouseTableSource',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSourceUnionAsMagentoSourceResponse(
  final MagentoSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MagentoSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsMariaDBSourceResponse(
  final MariaDBSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MariaDBSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsMarketoSourceResponse(
  final MarketoSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MarketoSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsMicrosoftAccessSourceResponse(
  final MicrosoftAccessSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'MicrosoftAccessSource',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSourceUnionAsMongoDbAtlasSourceResponse(
  final MongoDbAtlasSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'MongoDbAtlasSource',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSourceUnionAsMongoDbSourceResponse(
  final MongoDbSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MongoDbSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsMongoDbV2SourceResponse(
  final MongoDbV2SourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MongoDbV2Source', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsMySqlSourceResponse(
  final MySqlSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MySqlSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsNetezzaSourceResponse(
  final NetezzaSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'NetezzaSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsODataSourceResponse(
  final ODataSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ODataSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsOdbcSourceResponse(
  final OdbcSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'OdbcSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsOffice365SourceResponse(
  final Office365SourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Office365Source', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsOracleServiceCloudSourceResponse(
  final OracleServiceCloudSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'OracleServiceCloudSource',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSourceUnionAsOracleSourceResponse(
  final OracleSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'OracleSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsOrcSourceResponse(
  final OrcSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'OrcSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsParquetSourceResponse(
  final ParquetSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ParquetSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsPaypalSourceResponse(
  final PaypalSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'PaypalSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsPhoenixSourceResponse(
  final PhoenixSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'PhoenixSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsPostgreSqlSourceResponse(
  final PostgreSqlSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'PostgreSqlSource',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSourceUnionAsPostgreSqlV2SourceResponse(
  final PostgreSqlV2SourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'PostgreSqlV2Source',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSourceUnionAsPrestoSourceResponse(
  final PrestoSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'PrestoSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsQuickBooksSourceResponse(
  final QuickBooksSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'QuickBooksSource',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSourceUnionAsRelationalSourceResponse(
  final RelationalSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'RelationalSource',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSourceUnionAsResponsysSourceResponse(
  final ResponsysSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ResponsysSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsRestSourceResponse(
  final RestSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'RestSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsSalesforceMarketingCloudSourceResponse(
  final SalesforceMarketingCloudSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SalesforceMarketingCloudSource',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSourceUnionAsSalesforceServiceCloudSourceResponse(
  final SalesforceServiceCloudSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SalesforceServiceCloudSource',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSourceUnionAsSalesforceServiceCloudV2SourceResponse(
  final SalesforceServiceCloudV2SourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SalesforceServiceCloudV2Source',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSourceUnionAsSalesforceSourceResponse(
  final SalesforceSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SalesforceSource',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSourceUnionAsSalesforceV2SourceResponse(
  final SalesforceV2SourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SalesforceV2Source',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSourceUnionAsSapBwSourceResponse(
  final SapBwSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SapBwSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsSapCloudForCustomerSourceResponse(
  final SapCloudForCustomerSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SapCloudForCustomerSource',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSourceUnionAsSapEccSourceResponse(
  final SapEccSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SapEccSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsSapHanaSourceResponse(
  final SapHanaSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SapHanaSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsSapOdpSourceResponse(
  final SapOdpSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SapOdpSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsSapOpenHubSourceResponse(
  final SapOpenHubSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SapOpenHubSource',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSourceUnionAsSapTableSourceResponse(
  final SapTableSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SapTableSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsServiceNowSourceResponse(
  final ServiceNowSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ServiceNowSource',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSourceUnionAsServiceNowV2SourceResponse(
  final ServiceNowV2SourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ServiceNowV2Source',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSourceUnionAsSharePointOnlineListSourceResponse(
  final SharePointOnlineListSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SharePointOnlineListSource',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSourceUnionAsShopifySourceResponse(
  final ShopifySourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ShopifySource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsSnowflakeSourceResponse(
  final SnowflakeSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SnowflakeSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsSnowflakeV2SourceResponse(
  final SnowflakeV2SourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SnowflakeV2Source',
    ...value.toMap(),
  };
}

final class const CopyActivityResponseSourceUnionAsSparkSourceResponse(
  final SparkSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SparkSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsSqlDWSourceResponse(
  final SqlDWSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SqlDWSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsSqlMISourceResponse(
  final SqlMISourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SqlMISource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsSqlServerSourceResponse(
  final SqlServerSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SqlServerSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsSqlSourceResponse(
  final SqlSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SqlSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsSquareSourceResponse(
  final SquareSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SquareSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsSybaseSourceResponse(
  final SybaseSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SybaseSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsTabularSourceResponse(
  final TabularSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'TabularSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsTeradataSourceResponse(
  final TeradataSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'TeradataSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsVerticaSourceResponse(
  final VerticaSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'VerticaSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsWarehouseSourceResponse(
  final WarehouseSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'WarehouseSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsWebSourceResponse(
  final WebSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'WebSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsXeroSourceResponse(
  final XeroSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'XeroSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsXmlSourceResponse(
  final XmlSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'XmlSource', ...value.toMap()};
}

final class const CopyActivityResponseSourceUnionAsZohoSourceResponse(
  final ZohoSourceResponse value,
) extends CopyActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ZohoSource', ...value.toMap()};
}
