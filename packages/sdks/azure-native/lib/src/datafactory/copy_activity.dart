import 'package:pulumi/pulumi.dart' as pulumi;

import 'activity_dependency.dart';
import 'activity_policy.dart';
import 'amazon_mwssource.dart';
import 'amazon_rds_for_oracle_source.dart';
import 'amazon_rds_for_sql_server_source.dart';
import 'amazon_redshift_source.dart';
import 'avro_sink.dart';
import 'avro_source.dart';
import 'azure_blob_fssink.dart';
import 'azure_blob_fssource.dart';
import 'azure_data_explorer_sink.dart';
import 'azure_data_explorer_source.dart';
import 'azure_data_lake_store_sink.dart';
import 'azure_data_lake_store_source.dart';
import 'azure_databricks_delta_lake_sink.dart';
import 'azure_databricks_delta_lake_source.dart';
import 'azure_maria_dbsource.dart';
import 'azure_my_sql_sink.dart';
import 'azure_my_sql_source.dart';
import 'azure_postgre_sql_sink.dart';
import 'azure_postgre_sql_source.dart';
import 'azure_queue_sink.dart';
import 'azure_search_index_sink.dart';
import 'azure_sql_sink.dart';
import 'azure_sql_source.dart';
import 'azure_table_sink.dart';
import 'azure_table_source.dart';
import 'binary_sink.dart';
import 'binary_source.dart';
import 'blob_sink.dart';
import 'blob_source.dart';
import 'cassandra_source.dart';
import 'common_data_service_for_apps_sink.dart';
import 'common_data_service_for_apps_source.dart';
import 'concur_source.dart';
import 'cosmos_db_mongo_db_api_sink.dart';
import 'cosmos_db_mongo_db_api_source.dart';
import 'cosmos_db_sql_api_sink.dart';
import 'cosmos_db_sql_api_source.dart';
import 'couchbase_source.dart';
import 'dataset_reference.dart';
import 'db2_source.dart';
import 'delimited_text_sink.dart';
import 'delimited_text_source.dart';
import 'document_db_collection_sink.dart';
import 'document_db_collection_source.dart';
import 'drill_source.dart';
import 'dynamics_axsource.dart';
import 'dynamics_crm_sink.dart';
import 'dynamics_crm_source.dart';
import 'dynamics_sink.dart';
import 'dynamics_source.dart';
import 'eloqua_source.dart';
import 'excel_source.dart';
import 'file_system_sink.dart';
import 'file_system_source.dart';
import 'google_ad_words_source.dart';
import 'google_big_query_source.dart';
import 'google_big_query_v2_source.dart';
import 'greenplum_source.dart';
import 'hbase_source.dart';
import 'hdfs_source.dart';
import 'hive_source.dart';
import 'http_source.dart';
import 'hubspot_source.dart';
import 'iceberg_sink.dart';
import 'impala_source.dart';
import 'informix_sink.dart';
import 'informix_source.dart';
import 'jira_source.dart';
import 'json_sink.dart';
import 'json_source.dart';
import 'lake_house_table_sink.dart';
import 'lake_house_table_source.dart';
import 'linked_service_reference.dart';
import 'log_settings.dart';
import 'log_storage_settings.dart';
import 'magento_source.dart';
import 'maria_dbsource.dart';
import 'marketo_source.dart';
import 'microsoft_access_sink.dart';
import 'microsoft_access_source.dart';
import 'mongo_db_atlas_sink.dart';
import 'mongo_db_atlas_source.dart';
import 'mongo_db_source.dart';
import 'mongo_db_v2_sink.dart';
import 'mongo_db_v2_source.dart';
import 'my_sql_source.dart';
import 'netezza_source.dart';
import 'odata_source.dart';
import 'odbc_sink.dart';
import 'odbc_source.dart';
import 'office365_source.dart';
import 'oracle_service_cloud_source.dart';
import 'oracle_sink.dart';
import 'oracle_source.dart';
import 'orc_sink.dart';
import 'orc_source.dart';
import 'parquet_sink.dart';
import 'parquet_source.dart';
import 'paypal_source.dart';
import 'phoenix_source.dart';
import 'postgre_sql_source.dart';
import 'postgre_sql_v2_source.dart';
import 'presto_source.dart';
import 'quick_books_source.dart';
import 'redirect_incompatible_row_settings.dart';
import 'relational_source.dart';
import 'responsys_source.dart';
import 'rest_sink.dart';
import 'rest_source.dart';
import 'salesforce_marketing_cloud_source.dart';
import 'salesforce_service_cloud_sink.dart';
import 'salesforce_service_cloud_source.dart';
import 'salesforce_service_cloud_v2_sink.dart';
import 'salesforce_service_cloud_v2_source.dart';
import 'salesforce_sink.dart';
import 'salesforce_source.dart';
import 'salesforce_v2_sink.dart';
import 'salesforce_v2_source.dart';
import 'sap_bw_source.dart';
import 'sap_cloud_for_customer_sink.dart';
import 'sap_cloud_for_customer_source.dart';
import 'sap_ecc_source.dart';
import 'sap_hana_source.dart';
import 'sap_odp_source.dart';
import 'sap_open_hub_source.dart';
import 'sap_table_source.dart';
import 'service_now_source.dart';
import 'service_now_v2_source.dart';
import 'share_point_online_list_source.dart';
import 'shopify_source.dart';
import 'skip_error_file.dart';
import 'snowflake_sink.dart';
import 'snowflake_source.dart';
import 'snowflake_v2_sink.dart';
import 'snowflake_v2_source.dart';
import 'spark_source.dart';
import 'sql_dwsink.dart';
import 'sql_dwsource.dart';
import 'sql_misink.dart';
import 'sql_misource.dart';
import 'sql_server_sink.dart';
import 'sql_server_source.dart';
import 'sql_sink.dart';
import 'sql_source.dart';
import 'square_source.dart';
import 'staging_settings.dart';
import 'sybase_source.dart';
import 'tabular_source.dart';
import 'teradata_sink.dart';
import 'teradata_source.dart';
import 'user_property.dart';
import 'vertica_source.dart';
import 'warehouse_sink.dart';
import 'warehouse_source.dart';
import 'web_source.dart';
import 'xero_source.dart';
import 'xml_source.dart';
import 'zoho_source.dart';

/// Copy activity.
class const CopyActivity({
  /// Maximum number of data integration units that can be used to perform this data movement. Type: integer (or Expression with resultType integer), minimum: 0.
  final pulumi.Input<dynamic>? dataIntegrationUnits,

  /// Activity depends on condition.
  final pulumi.Input<List<ActivityDependency>?>? dependsOn,

  /// Activity description.
  final pulumi.Input<String?>? description,

  /// Whether to skip incompatible row. Default value is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? enableSkipIncompatibleRow,

  /// Specifies whether to copy data via an interim staging. Default value is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? enableStaging,

  /// List of inputs for the activity.
  final pulumi.Input<List<DatasetReference>?>? inputs,

  /// Linked service reference.
  final pulumi.Input<LinkedServiceReference?>? linkedServiceName,

  /// Log settings customer needs provide when enabling log.
  final pulumi.Input<LogSettings?>? logSettings,

  /// (Deprecated. Please use LogSettings) Log storage settings customer need to provide when enabling session log.
  final pulumi.Input<LogStorageSettings?>? logStorageSettings,

  /// Activity name.
  required final pulumi.Input<String> name,

  /// Status result of the activity when the state is set to Inactive. This is an optional property and if not provided when the activity is inactive, the status will be Succeeded by default.
  final pulumi.Input<dynamic>? onInactiveMarkAs,

  /// List of outputs for the activity.
  final pulumi.Input<List<DatasetReference>?>? outputs,

  /// Maximum number of concurrent sessions opened on the source or sink to avoid overloading the data store. Type: integer (or Expression with resultType integer), minimum: 0.
  final pulumi.Input<dynamic>? parallelCopies,

  /// Activity policy.
  final pulumi.Input<ActivityPolicy?>? policy,

  /// Preserve rules.
  final pulumi.Input<List<dynamic>?>? preserve,

  /// Preserve Rules.
  final pulumi.Input<List<dynamic>?>? preserveRules,

  /// Redirect incompatible row settings when EnableSkipIncompatibleRow is true.
  final pulumi.Input<RedirectIncompatibleRowSettings?>?
  redirectIncompatibleRowSettings,

  /// Copy activity sink.
  required final pulumi.Input<dynamic> sink,

  /// Specify the fault tolerance for data consistency.
  final pulumi.Input<SkipErrorFile?>? skipErrorFile,

  /// Copy activity source.
  required final pulumi.Input<dynamic> source,

  /// Specifies interim staging settings when EnableStaging is true.
  final pulumi.Input<StagingSettings?>? stagingSettings,

  /// Activity state. This is an optional property and if not provided, the state will be Active by default.
  final pulumi.Input<dynamic>? state,

  /// Copy activity translator. If not specified, tabular translator is used.
  final pulumi.Input<dynamic>? translator,

  /// Type of activity.
  /// Expected value is 'Copy'.
  required final pulumi.Input<String> type,

  /// Activity user properties.
  final pulumi.Input<List<UserProperty>?>? userProperties,

  /// Whether to enable Data Consistency validation. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? validateDataConsistency,
}) {
  /// Typed view of [sink].
  pulumi.Output<CopyActivitySinkUnion> get sinkValue =>
      pulumi.decodeUnionInput<CopyActivitySinkUnion>(
        sink,
        CopyActivitySinkUnion.fromValue,
      );

  /// Typed view of [source].
  pulumi.Output<CopyActivitySourceUnion> get sourceValue =>
      pulumi.decodeUnionInput<CopyActivitySourceUnion>(
        source,
        CopyActivitySourceUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataIntegrationUnits': ?dataIntegrationUnits,
      'dependsOn':
          ?pulumi.Input.mapOptionalInputValue<
            List<ActivityDependency>,
            List<Map<String, dynamic>>
          >(
            dependsOn,
            (value) =>
                pulumi.Input.encodeList<
                  ActivityDependency,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'enableSkipIncompatibleRow': ?enableSkipIncompatibleRow,
      'enableStaging': ?enableStaging,
      'inputs':
          ?pulumi.Input.mapOptionalInputValue<
            List<DatasetReference>,
            List<Map<String, dynamic>>
          >(
            inputs,
            (value) =>
                pulumi.Input.encodeList<DatasetReference, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'linkedServiceName':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceReference,
            Map<String, dynamic>
          >(linkedServiceName, (value) => value.toMap()),
      'logSettings':
          ?pulumi.Input.mapOptionalInputValue<
            LogSettings,
            Map<String, dynamic>
          >(logSettings, (value) => value.toMap()),
      'logStorageSettings':
          ?pulumi.Input.mapOptionalInputValue<
            LogStorageSettings,
            Map<String, dynamic>
          >(logStorageSettings, (value) => value.toMap()),
      'name': name,
      'onInactiveMarkAs': ?onInactiveMarkAs,
      'outputs':
          ?pulumi.Input.mapOptionalInputValue<
            List<DatasetReference>,
            List<Map<String, dynamic>>
          >(
            outputs,
            (value) =>
                pulumi.Input.encodeList<DatasetReference, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'parallelCopies': ?parallelCopies,
      'policy':
          ?pulumi.Input.mapOptionalInputValue<
            ActivityPolicy,
            Map<String, dynamic>
          >(policy, (value) => value.toMap()),
      'preserve': ?preserve,
      'preserveRules': ?preserveRules,
      'redirectIncompatibleRowSettings':
          ?pulumi.Input.mapOptionalInputValue<
            RedirectIncompatibleRowSettings,
            Map<String, dynamic>
          >(redirectIncompatibleRowSettings, (value) => value.toMap()),
      'sink': sink,
      'skipErrorFile':
          ?pulumi.Input.mapOptionalInputValue<
            SkipErrorFile,
            Map<String, dynamic>
          >(skipErrorFile, (value) => value.toMap()),
      'source': source,
      'stagingSettings':
          ?pulumi.Input.mapOptionalInputValue<
            StagingSettings,
            Map<String, dynamic>
          >(stagingSettings, (value) => value.toMap()),
      'state': ?state,
      'translator': ?translator,
      'type': type,
      'userProperties':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserProperty>,
            List<Map<String, dynamic>>
          >(
            userProperties,
            (value) =>
                pulumi.Input.encodeList<UserProperty, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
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
        (value) => pulumi.decodeObjectList(value, ActivityDependency.fromMap),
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
        (value) => pulumi.decodeObjectList(value, DatasetReference.fromMap),
      ),
      linkedServiceName: pulumi.decodeOptionalObjectInput(
        map['linkedServiceName'],
        LinkedServiceReference.fromMap,
      ),
      logSettings: pulumi.decodeOptionalObjectInput(
        map['logSettings'],
        LogSettings.fromMap,
      ),
      logStorageSettings: pulumi.decodeOptionalObjectInput(
        map['logStorageSettings'],
        LogStorageSettings.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      onInactiveMarkAs: pulumi.decodeOptionalInput(
        map['onInactiveMarkAs'],
        (value) => value,
      ),
      outputs: pulumi.decodeOptionalInput(
        map['outputs'],
        (value) => pulumi.decodeObjectList(value, DatasetReference.fromMap),
      ),
      parallelCopies: pulumi.decodeOptionalInput(
        map['parallelCopies'],
        (value) => value,
      ),
      policy: pulumi.decodeOptionalObjectInput(
        map['policy'],
        ActivityPolicy.fromMap,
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
        RedirectIncompatibleRowSettings.fromMap,
      ),
      sink: pulumi.decodeInput(map['sink'], (value) => value),
      skipErrorFile: pulumi.decodeOptionalObjectInput(
        map['skipErrorFile'],
        SkipErrorFile.fromMap,
      ),
      source: pulumi.decodeInput(map['source'], (value) => value),
      stagingSettings: pulumi.decodeOptionalObjectInput(
        map['stagingSettings'],
        StagingSettings.fromMap,
      ),
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
      translator: pulumi.decodeOptionalInput(
        map['translator'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userProperties: pulumi.decodeOptionalInput(
        map['userProperties'],
        (value) => pulumi.decodeObjectList(value, UserProperty.fromMap),
      ),
      validateDataConsistency: pulumi.decodeOptionalInput(
        map['validateDataConsistency'],
        (value) => value,
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class CopyActivitySinkUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    CopyActivitySinkUnion item => item,
    AvroSink item => CopyActivitySinkUnionAsAvroSink(item),
    AzureBlobFSSink item => CopyActivitySinkUnionAsAzureBlobFSSink(item),
    AzureDataExplorerSink item => CopyActivitySinkUnionAsAzureDataExplorerSink(
      item,
    ),
    AzureDataLakeStoreSink item =>
      CopyActivitySinkUnionAsAzureDataLakeStoreSink(item),
    AzureDatabricksDeltaLakeSink item =>
      CopyActivitySinkUnionAsAzureDatabricksDeltaLakeSink(item),
    AzureMySqlSink item => CopyActivitySinkUnionAsAzureMySqlSink(item),
    AzurePostgreSqlSink item => CopyActivitySinkUnionAsAzurePostgreSqlSink(
      item,
    ),
    AzureQueueSink item => CopyActivitySinkUnionAsAzureQueueSink(item),
    AzureSearchIndexSink item => CopyActivitySinkUnionAsAzureSearchIndexSink(
      item,
    ),
    AzureSqlSink item => CopyActivitySinkUnionAsAzureSqlSink(item),
    AzureTableSink item => CopyActivitySinkUnionAsAzureTableSink(item),
    BinarySink item => CopyActivitySinkUnionAsBinarySink(item),
    BlobSink item => CopyActivitySinkUnionAsBlobSink(item),
    CommonDataServiceForAppsSink item =>
      CopyActivitySinkUnionAsCommonDataServiceForAppsSink(item),
    CosmosDbMongoDbApiSink item =>
      CopyActivitySinkUnionAsCosmosDbMongoDbApiSink(item),
    CosmosDbSqlApiSink item => CopyActivitySinkUnionAsCosmosDbSqlApiSink(item),
    DelimitedTextSink item => CopyActivitySinkUnionAsDelimitedTextSink(item),
    DocumentDbCollectionSink item =>
      CopyActivitySinkUnionAsDocumentDbCollectionSink(item),
    DynamicsCrmSink item => CopyActivitySinkUnionAsDynamicsCrmSink(item),
    DynamicsSink item => CopyActivitySinkUnionAsDynamicsSink(item),
    FileSystemSink item => CopyActivitySinkUnionAsFileSystemSink(item),
    IcebergSink item => CopyActivitySinkUnionAsIcebergSink(item),
    InformixSink item => CopyActivitySinkUnionAsInformixSink(item),
    JsonSink item => CopyActivitySinkUnionAsJsonSink(item),
    LakeHouseTableSink item => CopyActivitySinkUnionAsLakeHouseTableSink(item),
    MicrosoftAccessSink item => CopyActivitySinkUnionAsMicrosoftAccessSink(
      item,
    ),
    MongoDbAtlasSink item => CopyActivitySinkUnionAsMongoDbAtlasSink(item),
    MongoDbV2Sink item => CopyActivitySinkUnionAsMongoDbV2Sink(item),
    OdbcSink item => CopyActivitySinkUnionAsOdbcSink(item),
    OracleSink item => CopyActivitySinkUnionAsOracleSink(item),
    OrcSink item => CopyActivitySinkUnionAsOrcSink(item),
    ParquetSink item => CopyActivitySinkUnionAsParquetSink(item),
    RestSink item => CopyActivitySinkUnionAsRestSink(item),
    SalesforceServiceCloudSink item =>
      CopyActivitySinkUnionAsSalesforceServiceCloudSink(item),
    SalesforceServiceCloudV2Sink item =>
      CopyActivitySinkUnionAsSalesforceServiceCloudV2Sink(item),
    SalesforceSink item => CopyActivitySinkUnionAsSalesforceSink(item),
    SalesforceV2Sink item => CopyActivitySinkUnionAsSalesforceV2Sink(item),
    SapCloudForCustomerSink item =>
      CopyActivitySinkUnionAsSapCloudForCustomerSink(item),
    SnowflakeSink item => CopyActivitySinkUnionAsSnowflakeSink(item),
    SnowflakeV2Sink item => CopyActivitySinkUnionAsSnowflakeV2Sink(item),
    SqlDWSink item => CopyActivitySinkUnionAsSqlDWSink(item),
    SqlMISink item => CopyActivitySinkUnionAsSqlMISink(item),
    SqlServerSink item => CopyActivitySinkUnionAsSqlServerSink(item),
    SqlSink item => CopyActivitySinkUnionAsSqlSink(item),
    TeradataSink item => CopyActivitySinkUnionAsTeradataSink(item),
    WarehouseSink item => CopyActivitySinkUnionAsWarehouseSink(item),
    Map map => pulumi.decodeObject(map, CopyActivitySinkUnion.fromMap),
    _ => throw FormatException('Invalid CopyActivitySinkUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AvroSink' => CopyActivitySinkUnionAsAvroSink(AvroSink.fromMap(map)),
    'AzureBlobFSSink' => CopyActivitySinkUnionAsAzureBlobFSSink(
      AzureBlobFSSink.fromMap(map),
    ),
    'AzureDataExplorerSink' => CopyActivitySinkUnionAsAzureDataExplorerSink(
      AzureDataExplorerSink.fromMap(map),
    ),
    'AzureDataLakeStoreSink' => CopyActivitySinkUnionAsAzureDataLakeStoreSink(
      AzureDataLakeStoreSink.fromMap(map),
    ),
    'AzureDatabricksDeltaLakeSink' =>
      CopyActivitySinkUnionAsAzureDatabricksDeltaLakeSink(
        AzureDatabricksDeltaLakeSink.fromMap(map),
      ),
    'AzureMySqlSink' => CopyActivitySinkUnionAsAzureMySqlSink(
      AzureMySqlSink.fromMap(map),
    ),
    'AzurePostgreSqlSink' => CopyActivitySinkUnionAsAzurePostgreSqlSink(
      AzurePostgreSqlSink.fromMap(map),
    ),
    'AzureQueueSink' => CopyActivitySinkUnionAsAzureQueueSink(
      AzureQueueSink.fromMap(map),
    ),
    'AzureSearchIndexSink' => CopyActivitySinkUnionAsAzureSearchIndexSink(
      AzureSearchIndexSink.fromMap(map),
    ),
    'AzureSqlSink' => CopyActivitySinkUnionAsAzureSqlSink(
      AzureSqlSink.fromMap(map),
    ),
    'AzureTableSink' => CopyActivitySinkUnionAsAzureTableSink(
      AzureTableSink.fromMap(map),
    ),
    'BinarySink' => CopyActivitySinkUnionAsBinarySink(BinarySink.fromMap(map)),
    'BlobSink' => CopyActivitySinkUnionAsBlobSink(BlobSink.fromMap(map)),
    'CommonDataServiceForAppsSink' =>
      CopyActivitySinkUnionAsCommonDataServiceForAppsSink(
        CommonDataServiceForAppsSink.fromMap(map),
      ),
    'CosmosDbMongoDbApiSink' => CopyActivitySinkUnionAsCosmosDbMongoDbApiSink(
      CosmosDbMongoDbApiSink.fromMap(map),
    ),
    'CosmosDbSqlApiSink' => CopyActivitySinkUnionAsCosmosDbSqlApiSink(
      CosmosDbSqlApiSink.fromMap(map),
    ),
    'DelimitedTextSink' => CopyActivitySinkUnionAsDelimitedTextSink(
      DelimitedTextSink.fromMap(map),
    ),
    'DocumentDbCollectionSink' =>
      CopyActivitySinkUnionAsDocumentDbCollectionSink(
        DocumentDbCollectionSink.fromMap(map),
      ),
    'DynamicsCrmSink' => CopyActivitySinkUnionAsDynamicsCrmSink(
      DynamicsCrmSink.fromMap(map),
    ),
    'DynamicsSink' => CopyActivitySinkUnionAsDynamicsSink(
      DynamicsSink.fromMap(map),
    ),
    'FileSystemSink' => CopyActivitySinkUnionAsFileSystemSink(
      FileSystemSink.fromMap(map),
    ),
    'IcebergSink' => CopyActivitySinkUnionAsIcebergSink(
      IcebergSink.fromMap(map),
    ),
    'InformixSink' => CopyActivitySinkUnionAsInformixSink(
      InformixSink.fromMap(map),
    ),
    'JsonSink' => CopyActivitySinkUnionAsJsonSink(JsonSink.fromMap(map)),
    'LakeHouseTableSink' => CopyActivitySinkUnionAsLakeHouseTableSink(
      LakeHouseTableSink.fromMap(map),
    ),
    'MicrosoftAccessSink' => CopyActivitySinkUnionAsMicrosoftAccessSink(
      MicrosoftAccessSink.fromMap(map),
    ),
    'MongoDbAtlasSink' => CopyActivitySinkUnionAsMongoDbAtlasSink(
      MongoDbAtlasSink.fromMap(map),
    ),
    'MongoDbV2Sink' => CopyActivitySinkUnionAsMongoDbV2Sink(
      MongoDbV2Sink.fromMap(map),
    ),
    'OdbcSink' => CopyActivitySinkUnionAsOdbcSink(OdbcSink.fromMap(map)),
    'OracleSink' => CopyActivitySinkUnionAsOracleSink(OracleSink.fromMap(map)),
    'OrcSink' => CopyActivitySinkUnionAsOrcSink(OrcSink.fromMap(map)),
    'ParquetSink' => CopyActivitySinkUnionAsParquetSink(
      ParquetSink.fromMap(map),
    ),
    'RestSink' => CopyActivitySinkUnionAsRestSink(RestSink.fromMap(map)),
    'SalesforceServiceCloudSink' =>
      CopyActivitySinkUnionAsSalesforceServiceCloudSink(
        SalesforceServiceCloudSink.fromMap(map),
      ),
    'SalesforceServiceCloudV2Sink' =>
      CopyActivitySinkUnionAsSalesforceServiceCloudV2Sink(
        SalesforceServiceCloudV2Sink.fromMap(map),
      ),
    'SalesforceSink' => CopyActivitySinkUnionAsSalesforceSink(
      SalesforceSink.fromMap(map),
    ),
    'SalesforceV2Sink' => CopyActivitySinkUnionAsSalesforceV2Sink(
      SalesforceV2Sink.fromMap(map),
    ),
    'SapCloudForCustomerSink' => CopyActivitySinkUnionAsSapCloudForCustomerSink(
      SapCloudForCustomerSink.fromMap(map),
    ),
    'SnowflakeSink' => CopyActivitySinkUnionAsSnowflakeSink(
      SnowflakeSink.fromMap(map),
    ),
    'SnowflakeV2Sink' => CopyActivitySinkUnionAsSnowflakeV2Sink(
      SnowflakeV2Sink.fromMap(map),
    ),
    'SqlDWSink' => CopyActivitySinkUnionAsSqlDWSink(SqlDWSink.fromMap(map)),
    'SqlMISink' => CopyActivitySinkUnionAsSqlMISink(SqlMISink.fromMap(map)),
    'SqlServerSink' => CopyActivitySinkUnionAsSqlServerSink(
      SqlServerSink.fromMap(map),
    ),
    'SqlSink' => CopyActivitySinkUnionAsSqlSink(SqlSink.fromMap(map)),
    'TeradataSink' => CopyActivitySinkUnionAsTeradataSink(
      TeradataSink.fromMap(map),
    ),
    'WarehouseSink' => CopyActivitySinkUnionAsWarehouseSink(
      WarehouseSink.fromMap(map),
    ),
    _ => throw FormatException('Unknown CopyActivitySinkUnion discriminator'),
  };
}

final class const CopyActivitySinkUnionAsAvroSink(final AvroSink value)
    extends CopyActivitySinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AvroSink', ...value.toMap()};
}

final class const CopyActivitySinkUnionAsAzureBlobFSSink(
  final AzureBlobFSSink value,
) extends CopyActivitySinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureBlobFSSink', ...value.toMap()};
}

final class const CopyActivitySinkUnionAsAzureDataExplorerSink(
  final AzureDataExplorerSink value,
) extends CopyActivitySinkUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataExplorerSink',
    ...value.toMap(),
  };
}

final class const CopyActivitySinkUnionAsAzureDataLakeStoreSink(
  final AzureDataLakeStoreSink value,
) extends CopyActivitySinkUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataLakeStoreSink',
    ...value.toMap(),
  };
}

final class const CopyActivitySinkUnionAsAzureDatabricksDeltaLakeSink(
  final AzureDatabricksDeltaLakeSink value,
) extends CopyActivitySinkUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDatabricksDeltaLakeSink',
    ...value.toMap(),
  };
}

final class const CopyActivitySinkUnionAsAzureMySqlSink(
  final AzureMySqlSink value,
) extends CopyActivitySinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureMySqlSink', ...value.toMap()};
}

final class const CopyActivitySinkUnionAsAzurePostgreSqlSink(
  final AzurePostgreSqlSink value,
) extends CopyActivitySinkUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzurePostgreSqlSink',
    ...value.toMap(),
  };
}

final class const CopyActivitySinkUnionAsAzureQueueSink(
  final AzureQueueSink value,
) extends CopyActivitySinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureQueueSink', ...value.toMap()};
}

final class const CopyActivitySinkUnionAsAzureSearchIndexSink(
  final AzureSearchIndexSink value,
) extends CopyActivitySinkUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureSearchIndexSink',
    ...value.toMap(),
  };
}

final class const CopyActivitySinkUnionAsAzureSqlSink(final AzureSqlSink value)
    extends CopyActivitySinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureSqlSink', ...value.toMap()};
}

final class const CopyActivitySinkUnionAsAzureTableSink(
  final AzureTableSink value,
) extends CopyActivitySinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureTableSink', ...value.toMap()};
}

final class const CopyActivitySinkUnionAsBinarySink(final BinarySink value)
    extends CopyActivitySinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'BinarySink', ...value.toMap()};
}

final class const CopyActivitySinkUnionAsBlobSink(final BlobSink value)
    extends CopyActivitySinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'BlobSink', ...value.toMap()};
}

final class const CopyActivitySinkUnionAsCommonDataServiceForAppsSink(
  final CommonDataServiceForAppsSink value,
) extends CopyActivitySinkUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'CommonDataServiceForAppsSink',
    ...value.toMap(),
  };
}

final class const CopyActivitySinkUnionAsCosmosDbMongoDbApiSink(
  final CosmosDbMongoDbApiSink value,
) extends CopyActivitySinkUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'CosmosDbMongoDbApiSink',
    ...value.toMap(),
  };
}

final class const CopyActivitySinkUnionAsCosmosDbSqlApiSink(
  final CosmosDbSqlApiSink value,
) extends CopyActivitySinkUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'CosmosDbSqlApiSink',
    ...value.toMap(),
  };
}

final class const CopyActivitySinkUnionAsDelimitedTextSink(
  final DelimitedTextSink value,
) extends CopyActivitySinkUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DelimitedTextSink',
    ...value.toMap(),
  };
}

final class const CopyActivitySinkUnionAsDocumentDbCollectionSink(
  final DocumentDbCollectionSink value,
) extends CopyActivitySinkUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DocumentDbCollectionSink',
    ...value.toMap(),
  };
}

final class const CopyActivitySinkUnionAsDynamicsCrmSink(
  final DynamicsCrmSink value,
) extends CopyActivitySinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'DynamicsCrmSink', ...value.toMap()};
}

final class const CopyActivitySinkUnionAsDynamicsSink(final DynamicsSink value)
    extends CopyActivitySinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'DynamicsSink', ...value.toMap()};
}

final class const CopyActivitySinkUnionAsFileSystemSink(
  final FileSystemSink value,
) extends CopyActivitySinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'FileSystemSink', ...value.toMap()};
}

final class const CopyActivitySinkUnionAsIcebergSink(final IcebergSink value)
    extends CopyActivitySinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'IcebergSink', ...value.toMap()};
}

final class const CopyActivitySinkUnionAsInformixSink(final InformixSink value)
    extends CopyActivitySinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'InformixSink', ...value.toMap()};
}

final class const CopyActivitySinkUnionAsJsonSink(final JsonSink value)
    extends CopyActivitySinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'JsonSink', ...value.toMap()};
}

final class const CopyActivitySinkUnionAsLakeHouseTableSink(
  final LakeHouseTableSink value,
) extends CopyActivitySinkUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'LakeHouseTableSink',
    ...value.toMap(),
  };
}

final class const CopyActivitySinkUnionAsMicrosoftAccessSink(
  final MicrosoftAccessSink value,
) extends CopyActivitySinkUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'MicrosoftAccessSink',
    ...value.toMap(),
  };
}

final class const CopyActivitySinkUnionAsMongoDbAtlasSink(
  final MongoDbAtlasSink value,
) extends CopyActivitySinkUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'MongoDbAtlasSink',
    ...value.toMap(),
  };
}

final class const CopyActivitySinkUnionAsMongoDbV2Sink(
  final MongoDbV2Sink value,
) extends CopyActivitySinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MongoDbV2Sink', ...value.toMap()};
}

final class const CopyActivitySinkUnionAsOdbcSink(final OdbcSink value)
    extends CopyActivitySinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'OdbcSink', ...value.toMap()};
}

final class const CopyActivitySinkUnionAsOracleSink(final OracleSink value)
    extends CopyActivitySinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'OracleSink', ...value.toMap()};
}

final class const CopyActivitySinkUnionAsOrcSink(final OrcSink value)
    extends CopyActivitySinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'OrcSink', ...value.toMap()};
}

final class const CopyActivitySinkUnionAsParquetSink(final ParquetSink value)
    extends CopyActivitySinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ParquetSink', ...value.toMap()};
}

final class const CopyActivitySinkUnionAsRestSink(final RestSink value)
    extends CopyActivitySinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'RestSink', ...value.toMap()};
}

final class const CopyActivitySinkUnionAsSalesforceServiceCloudSink(
  final SalesforceServiceCloudSink value,
) extends CopyActivitySinkUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SalesforceServiceCloudSink',
    ...value.toMap(),
  };
}

final class const CopyActivitySinkUnionAsSalesforceServiceCloudV2Sink(
  final SalesforceServiceCloudV2Sink value,
) extends CopyActivitySinkUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SalesforceServiceCloudV2Sink',
    ...value.toMap(),
  };
}

final class const CopyActivitySinkUnionAsSalesforceSink(
  final SalesforceSink value,
) extends CopyActivitySinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SalesforceSink', ...value.toMap()};
}

final class const CopyActivitySinkUnionAsSalesforceV2Sink(
  final SalesforceV2Sink value,
) extends CopyActivitySinkUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SalesforceV2Sink',
    ...value.toMap(),
  };
}

final class const CopyActivitySinkUnionAsSapCloudForCustomerSink(
  final SapCloudForCustomerSink value,
) extends CopyActivitySinkUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SapCloudForCustomerSink',
    ...value.toMap(),
  };
}

final class const CopyActivitySinkUnionAsSnowflakeSink(
  final SnowflakeSink value,
) extends CopyActivitySinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SnowflakeSink', ...value.toMap()};
}

final class const CopyActivitySinkUnionAsSnowflakeV2Sink(
  final SnowflakeV2Sink value,
) extends CopyActivitySinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SnowflakeV2Sink', ...value.toMap()};
}

final class const CopyActivitySinkUnionAsSqlDWSink(final SqlDWSink value)
    extends CopyActivitySinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SqlDWSink', ...value.toMap()};
}

final class const CopyActivitySinkUnionAsSqlMISink(final SqlMISink value)
    extends CopyActivitySinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SqlMISink', ...value.toMap()};
}

final class const CopyActivitySinkUnionAsSqlServerSink(
  final SqlServerSink value,
) extends CopyActivitySinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SqlServerSink', ...value.toMap()};
}

final class const CopyActivitySinkUnionAsSqlSink(final SqlSink value)
    extends CopyActivitySinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SqlSink', ...value.toMap()};
}

final class const CopyActivitySinkUnionAsTeradataSink(final TeradataSink value)
    extends CopyActivitySinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'TeradataSink', ...value.toMap()};
}

final class const CopyActivitySinkUnionAsWarehouseSink(
  final WarehouseSink value,
) extends CopyActivitySinkUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'WarehouseSink', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class CopyActivitySourceUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    CopyActivitySourceUnion item => item,
    AmazonMWSSource item => CopyActivitySourceUnionAsAmazonMWSSource(item),
    AmazonRdsForOracleSource item =>
      CopyActivitySourceUnionAsAmazonRdsForOracleSource(item),
    AmazonRdsForSqlServerSource item =>
      CopyActivitySourceUnionAsAmazonRdsForSqlServerSource(item),
    AmazonRedshiftSource item => CopyActivitySourceUnionAsAmazonRedshiftSource(
      item,
    ),
    AvroSource item => CopyActivitySourceUnionAsAvroSource(item),
    AzureBlobFSSource item => CopyActivitySourceUnionAsAzureBlobFSSource(item),
    AzureDataExplorerSource item =>
      CopyActivitySourceUnionAsAzureDataExplorerSource(item),
    AzureDataLakeStoreSource item =>
      CopyActivitySourceUnionAsAzureDataLakeStoreSource(item),
    AzureDatabricksDeltaLakeSource item =>
      CopyActivitySourceUnionAsAzureDatabricksDeltaLakeSource(item),
    AzureMariaDBSource item => CopyActivitySourceUnionAsAzureMariaDBSource(
      item,
    ),
    AzureMySqlSource item => CopyActivitySourceUnionAsAzureMySqlSource(item),
    AzurePostgreSqlSource item =>
      CopyActivitySourceUnionAsAzurePostgreSqlSource(item),
    AzureSqlSource item => CopyActivitySourceUnionAsAzureSqlSource(item),
    AzureTableSource item => CopyActivitySourceUnionAsAzureTableSource(item),
    BinarySource item => CopyActivitySourceUnionAsBinarySource(item),
    BlobSource item => CopyActivitySourceUnionAsBlobSource(item),
    CassandraSource item => CopyActivitySourceUnionAsCassandraSource(item),
    CommonDataServiceForAppsSource item =>
      CopyActivitySourceUnionAsCommonDataServiceForAppsSource(item),
    ConcurSource item => CopyActivitySourceUnionAsConcurSource(item),
    CosmosDbMongoDbApiSource item =>
      CopyActivitySourceUnionAsCosmosDbMongoDbApiSource(item),
    CosmosDbSqlApiSource item => CopyActivitySourceUnionAsCosmosDbSqlApiSource(
      item,
    ),
    CouchbaseSource item => CopyActivitySourceUnionAsCouchbaseSource(item),
    Db2Source item => CopyActivitySourceUnionAsDb2Source(item),
    DelimitedTextSource item => CopyActivitySourceUnionAsDelimitedTextSource(
      item,
    ),
    DocumentDbCollectionSource item =>
      CopyActivitySourceUnionAsDocumentDbCollectionSource(item),
    DrillSource item => CopyActivitySourceUnionAsDrillSource(item),
    DynamicsAXSource item => CopyActivitySourceUnionAsDynamicsAXSource(item),
    DynamicsCrmSource item => CopyActivitySourceUnionAsDynamicsCrmSource(item),
    DynamicsSource item => CopyActivitySourceUnionAsDynamicsSource(item),
    EloquaSource item => CopyActivitySourceUnionAsEloquaSource(item),
    ExcelSource item => CopyActivitySourceUnionAsExcelSource(item),
    FileSystemSource item => CopyActivitySourceUnionAsFileSystemSource(item),
    GoogleAdWordsSource item => CopyActivitySourceUnionAsGoogleAdWordsSource(
      item,
    ),
    GoogleBigQuerySource item => CopyActivitySourceUnionAsGoogleBigQuerySource(
      item,
    ),
    GoogleBigQueryV2Source item =>
      CopyActivitySourceUnionAsGoogleBigQueryV2Source(item),
    GreenplumSource item => CopyActivitySourceUnionAsGreenplumSource(item),
    HBaseSource item => CopyActivitySourceUnionAsHBaseSource(item),
    HdfsSource item => CopyActivitySourceUnionAsHdfsSource(item),
    HiveSource item => CopyActivitySourceUnionAsHiveSource(item),
    HttpSource item => CopyActivitySourceUnionAsHttpSource(item),
    HubspotSource item => CopyActivitySourceUnionAsHubspotSource(item),
    ImpalaSource item => CopyActivitySourceUnionAsImpalaSource(item),
    InformixSource item => CopyActivitySourceUnionAsInformixSource(item),
    JiraSource item => CopyActivitySourceUnionAsJiraSource(item),
    JsonSource item => CopyActivitySourceUnionAsJsonSource(item),
    LakeHouseTableSource item => CopyActivitySourceUnionAsLakeHouseTableSource(
      item,
    ),
    MagentoSource item => CopyActivitySourceUnionAsMagentoSource(item),
    MariaDBSource item => CopyActivitySourceUnionAsMariaDBSource(item),
    MarketoSource item => CopyActivitySourceUnionAsMarketoSource(item),
    MicrosoftAccessSource item =>
      CopyActivitySourceUnionAsMicrosoftAccessSource(item),
    MongoDbAtlasSource item => CopyActivitySourceUnionAsMongoDbAtlasSource(
      item,
    ),
    MongoDbSource item => CopyActivitySourceUnionAsMongoDbSource(item),
    MongoDbV2Source item => CopyActivitySourceUnionAsMongoDbV2Source(item),
    MySqlSource item => CopyActivitySourceUnionAsMySqlSource(item),
    NetezzaSource item => CopyActivitySourceUnionAsNetezzaSource(item),
    ODataSource item => CopyActivitySourceUnionAsODataSource(item),
    OdbcSource item => CopyActivitySourceUnionAsOdbcSource(item),
    Office365Source item => CopyActivitySourceUnionAsOffice365Source(item),
    OracleServiceCloudSource item =>
      CopyActivitySourceUnionAsOracleServiceCloudSource(item),
    OracleSource item => CopyActivitySourceUnionAsOracleSource(item),
    OrcSource item => CopyActivitySourceUnionAsOrcSource(item),
    ParquetSource item => CopyActivitySourceUnionAsParquetSource(item),
    PaypalSource item => CopyActivitySourceUnionAsPaypalSource(item),
    PhoenixSource item => CopyActivitySourceUnionAsPhoenixSource(item),
    PostgreSqlSource item => CopyActivitySourceUnionAsPostgreSqlSource(item),
    PostgreSqlV2Source item => CopyActivitySourceUnionAsPostgreSqlV2Source(
      item,
    ),
    PrestoSource item => CopyActivitySourceUnionAsPrestoSource(item),
    QuickBooksSource item => CopyActivitySourceUnionAsQuickBooksSource(item),
    RelationalSource item => CopyActivitySourceUnionAsRelationalSource(item),
    ResponsysSource item => CopyActivitySourceUnionAsResponsysSource(item),
    RestSource item => CopyActivitySourceUnionAsRestSource(item),
    SalesforceMarketingCloudSource item =>
      CopyActivitySourceUnionAsSalesforceMarketingCloudSource(item),
    SalesforceServiceCloudSource item =>
      CopyActivitySourceUnionAsSalesforceServiceCloudSource(item),
    SalesforceServiceCloudV2Source item =>
      CopyActivitySourceUnionAsSalesforceServiceCloudV2Source(item),
    SalesforceSource item => CopyActivitySourceUnionAsSalesforceSource(item),
    SalesforceV2Source item => CopyActivitySourceUnionAsSalesforceV2Source(
      item,
    ),
    SapBwSource item => CopyActivitySourceUnionAsSapBwSource(item),
    SapCloudForCustomerSource item =>
      CopyActivitySourceUnionAsSapCloudForCustomerSource(item),
    SapEccSource item => CopyActivitySourceUnionAsSapEccSource(item),
    SapHanaSource item => CopyActivitySourceUnionAsSapHanaSource(item),
    SapOdpSource item => CopyActivitySourceUnionAsSapOdpSource(item),
    SapOpenHubSource item => CopyActivitySourceUnionAsSapOpenHubSource(item),
    SapTableSource item => CopyActivitySourceUnionAsSapTableSource(item),
    ServiceNowSource item => CopyActivitySourceUnionAsServiceNowSource(item),
    ServiceNowV2Source item => CopyActivitySourceUnionAsServiceNowV2Source(
      item,
    ),
    SharePointOnlineListSource item =>
      CopyActivitySourceUnionAsSharePointOnlineListSource(item),
    ShopifySource item => CopyActivitySourceUnionAsShopifySource(item),
    SnowflakeSource item => CopyActivitySourceUnionAsSnowflakeSource(item),
    SnowflakeV2Source item => CopyActivitySourceUnionAsSnowflakeV2Source(item),
    SparkSource item => CopyActivitySourceUnionAsSparkSource(item),
    SqlDWSource item => CopyActivitySourceUnionAsSqlDWSource(item),
    SqlMISource item => CopyActivitySourceUnionAsSqlMISource(item),
    SqlServerSource item => CopyActivitySourceUnionAsSqlServerSource(item),
    SqlSource item => CopyActivitySourceUnionAsSqlSource(item),
    SquareSource item => CopyActivitySourceUnionAsSquareSource(item),
    SybaseSource item => CopyActivitySourceUnionAsSybaseSource(item),
    TabularSource item => CopyActivitySourceUnionAsTabularSource(item),
    TeradataSource item => CopyActivitySourceUnionAsTeradataSource(item),
    VerticaSource item => CopyActivitySourceUnionAsVerticaSource(item),
    WarehouseSource item => CopyActivitySourceUnionAsWarehouseSource(item),
    WebSource item => CopyActivitySourceUnionAsWebSource(item),
    XeroSource item => CopyActivitySourceUnionAsXeroSource(item),
    XmlSource item => CopyActivitySourceUnionAsXmlSource(item),
    ZohoSource item => CopyActivitySourceUnionAsZohoSource(item),
    Map map => pulumi.decodeObject(map, CopyActivitySourceUnion.fromMap),
    _ => throw FormatException('Invalid CopyActivitySourceUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AmazonMWSSource' => CopyActivitySourceUnionAsAmazonMWSSource(
      AmazonMWSSource.fromMap(map),
    ),
    'AmazonRdsForOracleSource' =>
      CopyActivitySourceUnionAsAmazonRdsForOracleSource(
        AmazonRdsForOracleSource.fromMap(map),
      ),
    'AmazonRdsForSqlServerSource' =>
      CopyActivitySourceUnionAsAmazonRdsForSqlServerSource(
        AmazonRdsForSqlServerSource.fromMap(map),
      ),
    'AmazonRedshiftSource' => CopyActivitySourceUnionAsAmazonRedshiftSource(
      AmazonRedshiftSource.fromMap(map),
    ),
    'AvroSource' => CopyActivitySourceUnionAsAvroSource(
      AvroSource.fromMap(map),
    ),
    'AzureBlobFSSource' => CopyActivitySourceUnionAsAzureBlobFSSource(
      AzureBlobFSSource.fromMap(map),
    ),
    'AzureDataExplorerSource' =>
      CopyActivitySourceUnionAsAzureDataExplorerSource(
        AzureDataExplorerSource.fromMap(map),
      ),
    'AzureDataLakeStoreSource' =>
      CopyActivitySourceUnionAsAzureDataLakeStoreSource(
        AzureDataLakeStoreSource.fromMap(map),
      ),
    'AzureDatabricksDeltaLakeSource' =>
      CopyActivitySourceUnionAsAzureDatabricksDeltaLakeSource(
        AzureDatabricksDeltaLakeSource.fromMap(map),
      ),
    'AzureMariaDBSource' => CopyActivitySourceUnionAsAzureMariaDBSource(
      AzureMariaDBSource.fromMap(map),
    ),
    'AzureMySqlSource' => CopyActivitySourceUnionAsAzureMySqlSource(
      AzureMySqlSource.fromMap(map),
    ),
    'AzurePostgreSqlSource' => CopyActivitySourceUnionAsAzurePostgreSqlSource(
      AzurePostgreSqlSource.fromMap(map),
    ),
    'AzureSqlSource' => CopyActivitySourceUnionAsAzureSqlSource(
      AzureSqlSource.fromMap(map),
    ),
    'AzureTableSource' => CopyActivitySourceUnionAsAzureTableSource(
      AzureTableSource.fromMap(map),
    ),
    'BinarySource' => CopyActivitySourceUnionAsBinarySource(
      BinarySource.fromMap(map),
    ),
    'BlobSource' => CopyActivitySourceUnionAsBlobSource(
      BlobSource.fromMap(map),
    ),
    'CassandraSource' => CopyActivitySourceUnionAsCassandraSource(
      CassandraSource.fromMap(map),
    ),
    'CommonDataServiceForAppsSource' =>
      CopyActivitySourceUnionAsCommonDataServiceForAppsSource(
        CommonDataServiceForAppsSource.fromMap(map),
      ),
    'ConcurSource' => CopyActivitySourceUnionAsConcurSource(
      ConcurSource.fromMap(map),
    ),
    'CosmosDbMongoDbApiSource' =>
      CopyActivitySourceUnionAsCosmosDbMongoDbApiSource(
        CosmosDbMongoDbApiSource.fromMap(map),
      ),
    'CosmosDbSqlApiSource' => CopyActivitySourceUnionAsCosmosDbSqlApiSource(
      CosmosDbSqlApiSource.fromMap(map),
    ),
    'CouchbaseSource' => CopyActivitySourceUnionAsCouchbaseSource(
      CouchbaseSource.fromMap(map),
    ),
    'Db2Source' => CopyActivitySourceUnionAsDb2Source(Db2Source.fromMap(map)),
    'DelimitedTextSource' => CopyActivitySourceUnionAsDelimitedTextSource(
      DelimitedTextSource.fromMap(map),
    ),
    'DocumentDbCollectionSource' =>
      CopyActivitySourceUnionAsDocumentDbCollectionSource(
        DocumentDbCollectionSource.fromMap(map),
      ),
    'DrillSource' => CopyActivitySourceUnionAsDrillSource(
      DrillSource.fromMap(map),
    ),
    'DynamicsAXSource' => CopyActivitySourceUnionAsDynamicsAXSource(
      DynamicsAXSource.fromMap(map),
    ),
    'DynamicsCrmSource' => CopyActivitySourceUnionAsDynamicsCrmSource(
      DynamicsCrmSource.fromMap(map),
    ),
    'DynamicsSource' => CopyActivitySourceUnionAsDynamicsSource(
      DynamicsSource.fromMap(map),
    ),
    'EloquaSource' => CopyActivitySourceUnionAsEloquaSource(
      EloquaSource.fromMap(map),
    ),
    'ExcelSource' => CopyActivitySourceUnionAsExcelSource(
      ExcelSource.fromMap(map),
    ),
    'FileSystemSource' => CopyActivitySourceUnionAsFileSystemSource(
      FileSystemSource.fromMap(map),
    ),
    'GoogleAdWordsSource' => CopyActivitySourceUnionAsGoogleAdWordsSource(
      GoogleAdWordsSource.fromMap(map),
    ),
    'GoogleBigQuerySource' => CopyActivitySourceUnionAsGoogleBigQuerySource(
      GoogleBigQuerySource.fromMap(map),
    ),
    'GoogleBigQueryV2Source' => CopyActivitySourceUnionAsGoogleBigQueryV2Source(
      GoogleBigQueryV2Source.fromMap(map),
    ),
    'GreenplumSource' => CopyActivitySourceUnionAsGreenplumSource(
      GreenplumSource.fromMap(map),
    ),
    'HBaseSource' => CopyActivitySourceUnionAsHBaseSource(
      HBaseSource.fromMap(map),
    ),
    'HdfsSource' => CopyActivitySourceUnionAsHdfsSource(
      HdfsSource.fromMap(map),
    ),
    'HiveSource' => CopyActivitySourceUnionAsHiveSource(
      HiveSource.fromMap(map),
    ),
    'HttpSource' => CopyActivitySourceUnionAsHttpSource(
      HttpSource.fromMap(map),
    ),
    'HubspotSource' => CopyActivitySourceUnionAsHubspotSource(
      HubspotSource.fromMap(map),
    ),
    'ImpalaSource' => CopyActivitySourceUnionAsImpalaSource(
      ImpalaSource.fromMap(map),
    ),
    'InformixSource' => CopyActivitySourceUnionAsInformixSource(
      InformixSource.fromMap(map),
    ),
    'JiraSource' => CopyActivitySourceUnionAsJiraSource(
      JiraSource.fromMap(map),
    ),
    'JsonSource' => CopyActivitySourceUnionAsJsonSource(
      JsonSource.fromMap(map),
    ),
    'LakeHouseTableSource' => CopyActivitySourceUnionAsLakeHouseTableSource(
      LakeHouseTableSource.fromMap(map),
    ),
    'MagentoSource' => CopyActivitySourceUnionAsMagentoSource(
      MagentoSource.fromMap(map),
    ),
    'MariaDBSource' => CopyActivitySourceUnionAsMariaDBSource(
      MariaDBSource.fromMap(map),
    ),
    'MarketoSource' => CopyActivitySourceUnionAsMarketoSource(
      MarketoSource.fromMap(map),
    ),
    'MicrosoftAccessSource' => CopyActivitySourceUnionAsMicrosoftAccessSource(
      MicrosoftAccessSource.fromMap(map),
    ),
    'MongoDbAtlasSource' => CopyActivitySourceUnionAsMongoDbAtlasSource(
      MongoDbAtlasSource.fromMap(map),
    ),
    'MongoDbSource' => CopyActivitySourceUnionAsMongoDbSource(
      MongoDbSource.fromMap(map),
    ),
    'MongoDbV2Source' => CopyActivitySourceUnionAsMongoDbV2Source(
      MongoDbV2Source.fromMap(map),
    ),
    'MySqlSource' => CopyActivitySourceUnionAsMySqlSource(
      MySqlSource.fromMap(map),
    ),
    'NetezzaSource' => CopyActivitySourceUnionAsNetezzaSource(
      NetezzaSource.fromMap(map),
    ),
    'ODataSource' => CopyActivitySourceUnionAsODataSource(
      ODataSource.fromMap(map),
    ),
    'OdbcSource' => CopyActivitySourceUnionAsOdbcSource(
      OdbcSource.fromMap(map),
    ),
    'Office365Source' => CopyActivitySourceUnionAsOffice365Source(
      Office365Source.fromMap(map),
    ),
    'OracleServiceCloudSource' =>
      CopyActivitySourceUnionAsOracleServiceCloudSource(
        OracleServiceCloudSource.fromMap(map),
      ),
    'OracleSource' => CopyActivitySourceUnionAsOracleSource(
      OracleSource.fromMap(map),
    ),
    'OrcSource' => CopyActivitySourceUnionAsOrcSource(OrcSource.fromMap(map)),
    'ParquetSource' => CopyActivitySourceUnionAsParquetSource(
      ParquetSource.fromMap(map),
    ),
    'PaypalSource' => CopyActivitySourceUnionAsPaypalSource(
      PaypalSource.fromMap(map),
    ),
    'PhoenixSource' => CopyActivitySourceUnionAsPhoenixSource(
      PhoenixSource.fromMap(map),
    ),
    'PostgreSqlSource' => CopyActivitySourceUnionAsPostgreSqlSource(
      PostgreSqlSource.fromMap(map),
    ),
    'PostgreSqlV2Source' => CopyActivitySourceUnionAsPostgreSqlV2Source(
      PostgreSqlV2Source.fromMap(map),
    ),
    'PrestoSource' => CopyActivitySourceUnionAsPrestoSource(
      PrestoSource.fromMap(map),
    ),
    'QuickBooksSource' => CopyActivitySourceUnionAsQuickBooksSource(
      QuickBooksSource.fromMap(map),
    ),
    'RelationalSource' => CopyActivitySourceUnionAsRelationalSource(
      RelationalSource.fromMap(map),
    ),
    'ResponsysSource' => CopyActivitySourceUnionAsResponsysSource(
      ResponsysSource.fromMap(map),
    ),
    'RestSource' => CopyActivitySourceUnionAsRestSource(
      RestSource.fromMap(map),
    ),
    'SalesforceMarketingCloudSource' =>
      CopyActivitySourceUnionAsSalesforceMarketingCloudSource(
        SalesforceMarketingCloudSource.fromMap(map),
      ),
    'SalesforceServiceCloudSource' =>
      CopyActivitySourceUnionAsSalesforceServiceCloudSource(
        SalesforceServiceCloudSource.fromMap(map),
      ),
    'SalesforceServiceCloudV2Source' =>
      CopyActivitySourceUnionAsSalesforceServiceCloudV2Source(
        SalesforceServiceCloudV2Source.fromMap(map),
      ),
    'SalesforceSource' => CopyActivitySourceUnionAsSalesforceSource(
      SalesforceSource.fromMap(map),
    ),
    'SalesforceV2Source' => CopyActivitySourceUnionAsSalesforceV2Source(
      SalesforceV2Source.fromMap(map),
    ),
    'SapBwSource' => CopyActivitySourceUnionAsSapBwSource(
      SapBwSource.fromMap(map),
    ),
    'SapCloudForCustomerSource' =>
      CopyActivitySourceUnionAsSapCloudForCustomerSource(
        SapCloudForCustomerSource.fromMap(map),
      ),
    'SapEccSource' => CopyActivitySourceUnionAsSapEccSource(
      SapEccSource.fromMap(map),
    ),
    'SapHanaSource' => CopyActivitySourceUnionAsSapHanaSource(
      SapHanaSource.fromMap(map),
    ),
    'SapOdpSource' => CopyActivitySourceUnionAsSapOdpSource(
      SapOdpSource.fromMap(map),
    ),
    'SapOpenHubSource' => CopyActivitySourceUnionAsSapOpenHubSource(
      SapOpenHubSource.fromMap(map),
    ),
    'SapTableSource' => CopyActivitySourceUnionAsSapTableSource(
      SapTableSource.fromMap(map),
    ),
    'ServiceNowSource' => CopyActivitySourceUnionAsServiceNowSource(
      ServiceNowSource.fromMap(map),
    ),
    'ServiceNowV2Source' => CopyActivitySourceUnionAsServiceNowV2Source(
      ServiceNowV2Source.fromMap(map),
    ),
    'SharePointOnlineListSource' =>
      CopyActivitySourceUnionAsSharePointOnlineListSource(
        SharePointOnlineListSource.fromMap(map),
      ),
    'ShopifySource' => CopyActivitySourceUnionAsShopifySource(
      ShopifySource.fromMap(map),
    ),
    'SnowflakeSource' => CopyActivitySourceUnionAsSnowflakeSource(
      SnowflakeSource.fromMap(map),
    ),
    'SnowflakeV2Source' => CopyActivitySourceUnionAsSnowflakeV2Source(
      SnowflakeV2Source.fromMap(map),
    ),
    'SparkSource' => CopyActivitySourceUnionAsSparkSource(
      SparkSource.fromMap(map),
    ),
    'SqlDWSource' => CopyActivitySourceUnionAsSqlDWSource(
      SqlDWSource.fromMap(map),
    ),
    'SqlMISource' => CopyActivitySourceUnionAsSqlMISource(
      SqlMISource.fromMap(map),
    ),
    'SqlServerSource' => CopyActivitySourceUnionAsSqlServerSource(
      SqlServerSource.fromMap(map),
    ),
    'SqlSource' => CopyActivitySourceUnionAsSqlSource(SqlSource.fromMap(map)),
    'SquareSource' => CopyActivitySourceUnionAsSquareSource(
      SquareSource.fromMap(map),
    ),
    'SybaseSource' => CopyActivitySourceUnionAsSybaseSource(
      SybaseSource.fromMap(map),
    ),
    'TabularSource' => CopyActivitySourceUnionAsTabularSource(
      TabularSource.fromMap(map),
    ),
    'TeradataSource' => CopyActivitySourceUnionAsTeradataSource(
      TeradataSource.fromMap(map),
    ),
    'VerticaSource' => CopyActivitySourceUnionAsVerticaSource(
      VerticaSource.fromMap(map),
    ),
    'WarehouseSource' => CopyActivitySourceUnionAsWarehouseSource(
      WarehouseSource.fromMap(map),
    ),
    'WebSource' => CopyActivitySourceUnionAsWebSource(WebSource.fromMap(map)),
    'XeroSource' => CopyActivitySourceUnionAsXeroSource(
      XeroSource.fromMap(map),
    ),
    'XmlSource' => CopyActivitySourceUnionAsXmlSource(XmlSource.fromMap(map)),
    'ZohoSource' => CopyActivitySourceUnionAsZohoSource(
      ZohoSource.fromMap(map),
    ),
    _ => throw FormatException('Unknown CopyActivitySourceUnion discriminator'),
  };
}

final class const CopyActivitySourceUnionAsAmazonMWSSource(
  final AmazonMWSSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AmazonMWSSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsAmazonRdsForOracleSource(
  final AmazonRdsForOracleSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonRdsForOracleSource',
    ...value.toMap(),
  };
}

final class const CopyActivitySourceUnionAsAmazonRdsForSqlServerSource(
  final AmazonRdsForSqlServerSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonRdsForSqlServerSource',
    ...value.toMap(),
  };
}

final class const CopyActivitySourceUnionAsAmazonRedshiftSource(
  final AmazonRedshiftSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonRedshiftSource',
    ...value.toMap(),
  };
}

final class const CopyActivitySourceUnionAsAvroSource(final AvroSource value)
    extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AvroSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsAzureBlobFSSource(
  final AzureBlobFSSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobFSSource',
    ...value.toMap(),
  };
}

final class const CopyActivitySourceUnionAsAzureDataExplorerSource(
  final AzureDataExplorerSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataExplorerSource',
    ...value.toMap(),
  };
}

final class const CopyActivitySourceUnionAsAzureDataLakeStoreSource(
  final AzureDataLakeStoreSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataLakeStoreSource',
    ...value.toMap(),
  };
}

final class const CopyActivitySourceUnionAsAzureDatabricksDeltaLakeSource(
  final AzureDatabricksDeltaLakeSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDatabricksDeltaLakeSource',
    ...value.toMap(),
  };
}

final class const CopyActivitySourceUnionAsAzureMariaDBSource(
  final AzureMariaDBSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMariaDBSource',
    ...value.toMap(),
  };
}

final class const CopyActivitySourceUnionAsAzureMySqlSource(
  final AzureMySqlSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMySqlSource',
    ...value.toMap(),
  };
}

final class const CopyActivitySourceUnionAsAzurePostgreSqlSource(
  final AzurePostgreSqlSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzurePostgreSqlSource',
    ...value.toMap(),
  };
}

final class const CopyActivitySourceUnionAsAzureSqlSource(
  final AzureSqlSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureSqlSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsAzureTableSource(
  final AzureTableSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureTableSource',
    ...value.toMap(),
  };
}

final class const CopyActivitySourceUnionAsBinarySource(
  final BinarySource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'BinarySource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsBlobSource(final BlobSource value)
    extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'BlobSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsCassandraSource(
  final CassandraSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'CassandraSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsCommonDataServiceForAppsSource(
  final CommonDataServiceForAppsSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'CommonDataServiceForAppsSource',
    ...value.toMap(),
  };
}

final class const CopyActivitySourceUnionAsConcurSource(
  final ConcurSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ConcurSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsCosmosDbMongoDbApiSource(
  final CosmosDbMongoDbApiSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'CosmosDbMongoDbApiSource',
    ...value.toMap(),
  };
}

final class const CopyActivitySourceUnionAsCosmosDbSqlApiSource(
  final CosmosDbSqlApiSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'CosmosDbSqlApiSource',
    ...value.toMap(),
  };
}

final class const CopyActivitySourceUnionAsCouchbaseSource(
  final CouchbaseSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'CouchbaseSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsDb2Source(final Db2Source value)
    extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Db2Source', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsDelimitedTextSource(
  final DelimitedTextSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DelimitedTextSource',
    ...value.toMap(),
  };
}

final class const CopyActivitySourceUnionAsDocumentDbCollectionSource(
  final DocumentDbCollectionSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DocumentDbCollectionSource',
    ...value.toMap(),
  };
}

final class const CopyActivitySourceUnionAsDrillSource(final DrillSource value)
    extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'DrillSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsDynamicsAXSource(
  final DynamicsAXSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DynamicsAXSource',
    ...value.toMap(),
  };
}

final class const CopyActivitySourceUnionAsDynamicsCrmSource(
  final DynamicsCrmSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DynamicsCrmSource',
    ...value.toMap(),
  };
}

final class const CopyActivitySourceUnionAsDynamicsSource(
  final DynamicsSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'DynamicsSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsEloquaSource(
  final EloquaSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'EloquaSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsExcelSource(final ExcelSource value)
    extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ExcelSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsFileSystemSource(
  final FileSystemSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FileSystemSource',
    ...value.toMap(),
  };
}

final class const CopyActivitySourceUnionAsGoogleAdWordsSource(
  final GoogleAdWordsSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GoogleAdWordsSource',
    ...value.toMap(),
  };
}

final class const CopyActivitySourceUnionAsGoogleBigQuerySource(
  final GoogleBigQuerySource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GoogleBigQuerySource',
    ...value.toMap(),
  };
}

final class const CopyActivitySourceUnionAsGoogleBigQueryV2Source(
  final GoogleBigQueryV2Source value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GoogleBigQueryV2Source',
    ...value.toMap(),
  };
}

final class const CopyActivitySourceUnionAsGreenplumSource(
  final GreenplumSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'GreenplumSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsHBaseSource(final HBaseSource value)
    extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HBaseSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsHdfsSource(final HdfsSource value)
    extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HdfsSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsHiveSource(final HiveSource value)
    extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HiveSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsHttpSource(final HttpSource value)
    extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HttpSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsHubspotSource(
  final HubspotSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HubspotSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsImpalaSource(
  final ImpalaSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ImpalaSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsInformixSource(
  final InformixSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'InformixSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsJiraSource(final JiraSource value)
    extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'JiraSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsJsonSource(final JsonSource value)
    extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'JsonSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsLakeHouseTableSource(
  final LakeHouseTableSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'LakeHouseTableSource',
    ...value.toMap(),
  };
}

final class const CopyActivitySourceUnionAsMagentoSource(
  final MagentoSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MagentoSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsMariaDBSource(
  final MariaDBSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MariaDBSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsMarketoSource(
  final MarketoSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MarketoSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsMicrosoftAccessSource(
  final MicrosoftAccessSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'MicrosoftAccessSource',
    ...value.toMap(),
  };
}

final class const CopyActivitySourceUnionAsMongoDbAtlasSource(
  final MongoDbAtlasSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'MongoDbAtlasSource',
    ...value.toMap(),
  };
}

final class const CopyActivitySourceUnionAsMongoDbSource(
  final MongoDbSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MongoDbSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsMongoDbV2Source(
  final MongoDbV2Source value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MongoDbV2Source', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsMySqlSource(final MySqlSource value)
    extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MySqlSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsNetezzaSource(
  final NetezzaSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'NetezzaSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsODataSource(final ODataSource value)
    extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ODataSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsOdbcSource(final OdbcSource value)
    extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'OdbcSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsOffice365Source(
  final Office365Source value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Office365Source', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsOracleServiceCloudSource(
  final OracleServiceCloudSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'OracleServiceCloudSource',
    ...value.toMap(),
  };
}

final class const CopyActivitySourceUnionAsOracleSource(
  final OracleSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'OracleSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsOrcSource(final OrcSource value)
    extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'OrcSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsParquetSource(
  final ParquetSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ParquetSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsPaypalSource(
  final PaypalSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'PaypalSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsPhoenixSource(
  final PhoenixSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'PhoenixSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsPostgreSqlSource(
  final PostgreSqlSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'PostgreSqlSource',
    ...value.toMap(),
  };
}

final class const CopyActivitySourceUnionAsPostgreSqlV2Source(
  final PostgreSqlV2Source value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'PostgreSqlV2Source',
    ...value.toMap(),
  };
}

final class const CopyActivitySourceUnionAsPrestoSource(
  final PrestoSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'PrestoSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsQuickBooksSource(
  final QuickBooksSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'QuickBooksSource',
    ...value.toMap(),
  };
}

final class const CopyActivitySourceUnionAsRelationalSource(
  final RelationalSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'RelationalSource',
    ...value.toMap(),
  };
}

final class const CopyActivitySourceUnionAsResponsysSource(
  final ResponsysSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ResponsysSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsRestSource(final RestSource value)
    extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'RestSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsSalesforceMarketingCloudSource(
  final SalesforceMarketingCloudSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SalesforceMarketingCloudSource',
    ...value.toMap(),
  };
}

final class const CopyActivitySourceUnionAsSalesforceServiceCloudSource(
  final SalesforceServiceCloudSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SalesforceServiceCloudSource',
    ...value.toMap(),
  };
}

final class const CopyActivitySourceUnionAsSalesforceServiceCloudV2Source(
  final SalesforceServiceCloudV2Source value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SalesforceServiceCloudV2Source',
    ...value.toMap(),
  };
}

final class const CopyActivitySourceUnionAsSalesforceSource(
  final SalesforceSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SalesforceSource',
    ...value.toMap(),
  };
}

final class const CopyActivitySourceUnionAsSalesforceV2Source(
  final SalesforceV2Source value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SalesforceV2Source',
    ...value.toMap(),
  };
}

final class const CopyActivitySourceUnionAsSapBwSource(final SapBwSource value)
    extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SapBwSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsSapCloudForCustomerSource(
  final SapCloudForCustomerSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SapCloudForCustomerSource',
    ...value.toMap(),
  };
}

final class const CopyActivitySourceUnionAsSapEccSource(
  final SapEccSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SapEccSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsSapHanaSource(
  final SapHanaSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SapHanaSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsSapOdpSource(
  final SapOdpSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SapOdpSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsSapOpenHubSource(
  final SapOpenHubSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SapOpenHubSource',
    ...value.toMap(),
  };
}

final class const CopyActivitySourceUnionAsSapTableSource(
  final SapTableSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SapTableSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsServiceNowSource(
  final ServiceNowSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ServiceNowSource',
    ...value.toMap(),
  };
}

final class const CopyActivitySourceUnionAsServiceNowV2Source(
  final ServiceNowV2Source value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ServiceNowV2Source',
    ...value.toMap(),
  };
}

final class const CopyActivitySourceUnionAsSharePointOnlineListSource(
  final SharePointOnlineListSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SharePointOnlineListSource',
    ...value.toMap(),
  };
}

final class const CopyActivitySourceUnionAsShopifySource(
  final ShopifySource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ShopifySource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsSnowflakeSource(
  final SnowflakeSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SnowflakeSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsSnowflakeV2Source(
  final SnowflakeV2Source value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SnowflakeV2Source',
    ...value.toMap(),
  };
}

final class const CopyActivitySourceUnionAsSparkSource(final SparkSource value)
    extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SparkSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsSqlDWSource(final SqlDWSource value)
    extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SqlDWSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsSqlMISource(final SqlMISource value)
    extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SqlMISource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsSqlServerSource(
  final SqlServerSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SqlServerSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsSqlSource(final SqlSource value)
    extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SqlSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsSquareSource(
  final SquareSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SquareSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsSybaseSource(
  final SybaseSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SybaseSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsTabularSource(
  final TabularSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'TabularSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsTeradataSource(
  final TeradataSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'TeradataSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsVerticaSource(
  final VerticaSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'VerticaSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsWarehouseSource(
  final WarehouseSource value,
) extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'WarehouseSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsWebSource(final WebSource value)
    extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'WebSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsXeroSource(final XeroSource value)
    extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'XeroSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsXmlSource(final XmlSource value)
    extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'XmlSource', ...value.toMap()};
}

final class const CopyActivitySourceUnionAsZohoSource(final ZohoSource value)
    extends CopyActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ZohoSource', ...value.toMap()};
}
