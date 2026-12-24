import 'package:pulumi/pulumi.dart' as pulumi;

import 'activity_dependency_response.dart';
import 'activity_policy_response.dart';
import 'amazon_mwssource_response.dart';
import 'amazon_rds_for_oracle_source_response.dart';
import 'amazon_rds_for_sql_server_source_response.dart';
import 'amazon_redshift_source_response.dart';
import 'avro_source_response.dart';
import 'azure_blob_fssource_response.dart';
import 'azure_data_explorer_source_response.dart';
import 'azure_data_lake_store_source_response.dart';
import 'azure_databricks_delta_lake_source_response.dart';
import 'azure_maria_dbsource_response.dart';
import 'azure_my_sql_source_response.dart';
import 'azure_postgre_sql_source_response.dart';
import 'azure_sql_source_response.dart';
import 'azure_table_source_response.dart';
import 'binary_source_response.dart';
import 'blob_source_response.dart';
import 'cassandra_source_response.dart';
import 'common_data_service_for_apps_source_response.dart';
import 'concur_source_response.dart';
import 'cosmos_db_mongo_db_api_source_response.dart';
import 'cosmos_db_sql_api_source_response.dart';
import 'couchbase_source_response.dart';
import 'dataset_reference_response.dart';
import 'db2_source_response.dart';
import 'delimited_text_source_response.dart';
import 'document_db_collection_source_response.dart';
import 'drill_source_response.dart';
import 'dynamics_axsource_response.dart';
import 'dynamics_crm_source_response.dart';
import 'dynamics_source_response.dart';
import 'eloqua_source_response.dart';
import 'excel_source_response.dart';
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
import 'impala_source_response.dart';
import 'informix_source_response.dart';
import 'jira_source_response.dart';
import 'json_source_response.dart';
import 'lake_house_table_source_response.dart';
import 'linked_service_reference_response.dart';
import 'magento_source_response.dart';
import 'maria_dbsource_response.dart';
import 'marketo_source_response.dart';
import 'microsoft_access_source_response.dart';
import 'mongo_db_atlas_source_response.dart';
import 'mongo_db_source_response.dart';
import 'mongo_db_v2_source_response.dart';
import 'my_sql_source_response.dart';
import 'netezza_source_response.dart';
import 'odata_source_response.dart';
import 'odbc_source_response.dart';
import 'office365_source_response.dart';
import 'oracle_service_cloud_source_response.dart';
import 'oracle_source_response.dart';
import 'orc_source_response.dart';
import 'parquet_source_response.dart';
import 'paypal_source_response.dart';
import 'phoenix_source_response.dart';
import 'postgre_sql_source_response.dart';
import 'postgre_sql_v2_source_response.dart';
import 'presto_source_response.dart';
import 'quick_books_source_response.dart';
import 'relational_source_response.dart';
import 'responsys_source_response.dart';
import 'rest_source_response.dart';
import 'salesforce_marketing_cloud_source_response.dart';
import 'salesforce_service_cloud_source_response.dart';
import 'salesforce_service_cloud_v2_source_response.dart';
import 'salesforce_source_response.dart';
import 'salesforce_v2_source_response.dart';
import 'sap_bw_source_response.dart';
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
import 'snowflake_source_response.dart';
import 'snowflake_v2_source_response.dart';
import 'spark_source_response.dart';
import 'sql_dwsource_response.dart';
import 'sql_misource_response.dart';
import 'sql_server_source_response.dart';
import 'sql_source_response.dart';
import 'square_source_response.dart';
import 'sybase_source_response.dart';
import 'tabular_source_response.dart';
import 'teradata_source_response.dart';
import 'user_property_response.dart';
import 'vertica_source_response.dart';
import 'warehouse_source_response.dart';
import 'web_source_response.dart';
import 'xero_source_response.dart';
import 'xml_source_response.dart';
import 'zoho_source_response.dart';

/// Lookup activity.
class const LookupActivityResponse({
  /// Lookup activity dataset reference.
  required final pulumi.Input<DatasetReferenceResponse> dataset,

  /// Activity depends on condition.
  final pulumi.Input<List<ActivityDependencyResponse>?>? dependsOn,

  /// Activity description.
  final pulumi.Input<String?>? description,

  /// Whether to return first row or all rows. Default value is true. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? firstRowOnly,

  /// Linked service reference.
  final pulumi.Input<LinkedServiceReferenceResponse?>? linkedServiceName,

  /// Activity name.
  required final pulumi.Input<String> name,

  /// Status result of the activity when the state is set to Inactive. This is an optional property and if not provided when the activity is inactive, the status will be Succeeded by default.
  final pulumi.Input<String?>? onInactiveMarkAs,

  /// Activity policy.
  final pulumi.Input<ActivityPolicyResponse?>? policy,

  /// Dataset-specific source properties, same as copy activity source.
  required final pulumi.Input<dynamic> source,

  /// Activity state. This is an optional property and if not provided, the state will be Active by default.
  final pulumi.Input<String?>? state,

  /// Indicates whether to treat decimal values as strings to avoid value overflow issue. This option is enabled for SnowflakeV2 connector only. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? treatDecimalAsString,

  /// Type of activity.
  /// Expected value is 'Lookup'.
  required final pulumi.Input<String> type,

  /// Activity user properties.
  final pulumi.Input<List<UserPropertyResponse>?>? userProperties,
}) {
  /// Typed view of [source].
  pulumi.Output<LookupActivityResponseSourceUnion> get sourceValue =>
      pulumi.decodeUnionInput<LookupActivityResponseSourceUnion>(
        source,
        LookupActivityResponseSourceUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataset':
          pulumi.Input.mapInputValue<
            DatasetReferenceResponse,
            Map<String, dynamic>
          >(dataset, (value) => value.toMap()),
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
      'firstRowOnly': ?firstRowOnly,
      'linkedServiceName':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceReferenceResponse,
            Map<String, dynamic>
          >(linkedServiceName, (value) => value.toMap()),
      'name': name,
      'onInactiveMarkAs': ?onInactiveMarkAs,
      'policy':
          ?pulumi.Input.mapOptionalInputValue<
            ActivityPolicyResponse,
            Map<String, dynamic>
          >(policy, (value) => value.toMap()),
      'source': source,
      'state': ?state,
      'treatDecimalAsString': ?treatDecimalAsString,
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
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataset: pulumi.decodeObjectInput(
        map['dataset'],
        DatasetReferenceResponse.fromMap,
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
      firstRowOnly: pulumi.decodeOptionalInput(
        map['firstRowOnly'],
        (value) => value,
      ),
      linkedServiceName: pulumi.decodeOptionalObjectInput(
        map['linkedServiceName'],
        LinkedServiceReferenceResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      onInactiveMarkAs: pulumi.decodeOptionalInput(
        map['onInactiveMarkAs'],
        pulumi.decodeString,
      ),
      policy: pulumi.decodeOptionalObjectInput(
        map['policy'],
        ActivityPolicyResponse.fromMap,
      ),
      source: pulumi.decodeInput(map['source'], (value) => value),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      treatDecimalAsString: pulumi.decodeOptionalInput(
        map['treatDecimalAsString'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userProperties: pulumi.decodeOptionalInput(
        map['userProperties'],
        (value) => pulumi.decodeObjectList(value, UserPropertyResponse.fromMap),
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class LookupActivityResponseSourceUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    LookupActivityResponseSourceUnion item => item,
    AmazonMWSSourceResponse item =>
      LookupActivityResponseSourceUnionAsAmazonMWSSourceResponse(item),
    AmazonRdsForOracleSourceResponse item =>
      LookupActivityResponseSourceUnionAsAmazonRdsForOracleSourceResponse(item),
    AmazonRdsForSqlServerSourceResponse item =>
      LookupActivityResponseSourceUnionAsAmazonRdsForSqlServerSourceResponse(
        item,
      ),
    AmazonRedshiftSourceResponse item =>
      LookupActivityResponseSourceUnionAsAmazonRedshiftSourceResponse(item),
    AvroSourceResponse item =>
      LookupActivityResponseSourceUnionAsAvroSourceResponse(item),
    AzureBlobFSSourceResponse item =>
      LookupActivityResponseSourceUnionAsAzureBlobFSSourceResponse(item),
    AzureDataExplorerSourceResponse item =>
      LookupActivityResponseSourceUnionAsAzureDataExplorerSourceResponse(item),
    AzureDataLakeStoreSourceResponse item =>
      LookupActivityResponseSourceUnionAsAzureDataLakeStoreSourceResponse(item),
    AzureDatabricksDeltaLakeSourceResponse item =>
      LookupActivityResponseSourceUnionAsAzureDatabricksDeltaLakeSourceResponse(
        item,
      ),
    AzureMariaDBSourceResponse item =>
      LookupActivityResponseSourceUnionAsAzureMariaDBSourceResponse(item),
    AzureMySqlSourceResponse item =>
      LookupActivityResponseSourceUnionAsAzureMySqlSourceResponse(item),
    AzurePostgreSqlSourceResponse item =>
      LookupActivityResponseSourceUnionAsAzurePostgreSqlSourceResponse(item),
    AzureSqlSourceResponse item =>
      LookupActivityResponseSourceUnionAsAzureSqlSourceResponse(item),
    AzureTableSourceResponse item =>
      LookupActivityResponseSourceUnionAsAzureTableSourceResponse(item),
    BinarySourceResponse item =>
      LookupActivityResponseSourceUnionAsBinarySourceResponse(item),
    BlobSourceResponse item =>
      LookupActivityResponseSourceUnionAsBlobSourceResponse(item),
    CassandraSourceResponse item =>
      LookupActivityResponseSourceUnionAsCassandraSourceResponse(item),
    CommonDataServiceForAppsSourceResponse item =>
      LookupActivityResponseSourceUnionAsCommonDataServiceForAppsSourceResponse(
        item,
      ),
    ConcurSourceResponse item =>
      LookupActivityResponseSourceUnionAsConcurSourceResponse(item),
    CosmosDbMongoDbApiSourceResponse item =>
      LookupActivityResponseSourceUnionAsCosmosDbMongoDbApiSourceResponse(item),
    CosmosDbSqlApiSourceResponse item =>
      LookupActivityResponseSourceUnionAsCosmosDbSqlApiSourceResponse(item),
    CouchbaseSourceResponse item =>
      LookupActivityResponseSourceUnionAsCouchbaseSourceResponse(item),
    Db2SourceResponse item =>
      LookupActivityResponseSourceUnionAsDb2SourceResponse(item),
    DelimitedTextSourceResponse item =>
      LookupActivityResponseSourceUnionAsDelimitedTextSourceResponse(item),
    DocumentDbCollectionSourceResponse item =>
      LookupActivityResponseSourceUnionAsDocumentDbCollectionSourceResponse(
        item,
      ),
    DrillSourceResponse item =>
      LookupActivityResponseSourceUnionAsDrillSourceResponse(item),
    DynamicsAXSourceResponse item =>
      LookupActivityResponseSourceUnionAsDynamicsAXSourceResponse(item),
    DynamicsCrmSourceResponse item =>
      LookupActivityResponseSourceUnionAsDynamicsCrmSourceResponse(item),
    DynamicsSourceResponse item =>
      LookupActivityResponseSourceUnionAsDynamicsSourceResponse(item),
    EloquaSourceResponse item =>
      LookupActivityResponseSourceUnionAsEloquaSourceResponse(item),
    ExcelSourceResponse item =>
      LookupActivityResponseSourceUnionAsExcelSourceResponse(item),
    FileSystemSourceResponse item =>
      LookupActivityResponseSourceUnionAsFileSystemSourceResponse(item),
    GoogleAdWordsSourceResponse item =>
      LookupActivityResponseSourceUnionAsGoogleAdWordsSourceResponse(item),
    GoogleBigQuerySourceResponse item =>
      LookupActivityResponseSourceUnionAsGoogleBigQuerySourceResponse(item),
    GoogleBigQueryV2SourceResponse item =>
      LookupActivityResponseSourceUnionAsGoogleBigQueryV2SourceResponse(item),
    GreenplumSourceResponse item =>
      LookupActivityResponseSourceUnionAsGreenplumSourceResponse(item),
    HBaseSourceResponse item =>
      LookupActivityResponseSourceUnionAsHBaseSourceResponse(item),
    HdfsSourceResponse item =>
      LookupActivityResponseSourceUnionAsHdfsSourceResponse(item),
    HiveSourceResponse item =>
      LookupActivityResponseSourceUnionAsHiveSourceResponse(item),
    HttpSourceResponse item =>
      LookupActivityResponseSourceUnionAsHttpSourceResponse(item),
    HubspotSourceResponse item =>
      LookupActivityResponseSourceUnionAsHubspotSourceResponse(item),
    ImpalaSourceResponse item =>
      LookupActivityResponseSourceUnionAsImpalaSourceResponse(item),
    InformixSourceResponse item =>
      LookupActivityResponseSourceUnionAsInformixSourceResponse(item),
    JiraSourceResponse item =>
      LookupActivityResponseSourceUnionAsJiraSourceResponse(item),
    JsonSourceResponse item =>
      LookupActivityResponseSourceUnionAsJsonSourceResponse(item),
    LakeHouseTableSourceResponse item =>
      LookupActivityResponseSourceUnionAsLakeHouseTableSourceResponse(item),
    MagentoSourceResponse item =>
      LookupActivityResponseSourceUnionAsMagentoSourceResponse(item),
    MariaDBSourceResponse item =>
      LookupActivityResponseSourceUnionAsMariaDBSourceResponse(item),
    MarketoSourceResponse item =>
      LookupActivityResponseSourceUnionAsMarketoSourceResponse(item),
    MicrosoftAccessSourceResponse item =>
      LookupActivityResponseSourceUnionAsMicrosoftAccessSourceResponse(item),
    MongoDbAtlasSourceResponse item =>
      LookupActivityResponseSourceUnionAsMongoDbAtlasSourceResponse(item),
    MongoDbSourceResponse item =>
      LookupActivityResponseSourceUnionAsMongoDbSourceResponse(item),
    MongoDbV2SourceResponse item =>
      LookupActivityResponseSourceUnionAsMongoDbV2SourceResponse(item),
    MySqlSourceResponse item =>
      LookupActivityResponseSourceUnionAsMySqlSourceResponse(item),
    NetezzaSourceResponse item =>
      LookupActivityResponseSourceUnionAsNetezzaSourceResponse(item),
    ODataSourceResponse item =>
      LookupActivityResponseSourceUnionAsODataSourceResponse(item),
    OdbcSourceResponse item =>
      LookupActivityResponseSourceUnionAsOdbcSourceResponse(item),
    Office365SourceResponse item =>
      LookupActivityResponseSourceUnionAsOffice365SourceResponse(item),
    OracleServiceCloudSourceResponse item =>
      LookupActivityResponseSourceUnionAsOracleServiceCloudSourceResponse(item),
    OracleSourceResponse item =>
      LookupActivityResponseSourceUnionAsOracleSourceResponse(item),
    OrcSourceResponse item =>
      LookupActivityResponseSourceUnionAsOrcSourceResponse(item),
    ParquetSourceResponse item =>
      LookupActivityResponseSourceUnionAsParquetSourceResponse(item),
    PaypalSourceResponse item =>
      LookupActivityResponseSourceUnionAsPaypalSourceResponse(item),
    PhoenixSourceResponse item =>
      LookupActivityResponseSourceUnionAsPhoenixSourceResponse(item),
    PostgreSqlSourceResponse item =>
      LookupActivityResponseSourceUnionAsPostgreSqlSourceResponse(item),
    PostgreSqlV2SourceResponse item =>
      LookupActivityResponseSourceUnionAsPostgreSqlV2SourceResponse(item),
    PrestoSourceResponse item =>
      LookupActivityResponseSourceUnionAsPrestoSourceResponse(item),
    QuickBooksSourceResponse item =>
      LookupActivityResponseSourceUnionAsQuickBooksSourceResponse(item),
    RelationalSourceResponse item =>
      LookupActivityResponseSourceUnionAsRelationalSourceResponse(item),
    ResponsysSourceResponse item =>
      LookupActivityResponseSourceUnionAsResponsysSourceResponse(item),
    RestSourceResponse item =>
      LookupActivityResponseSourceUnionAsRestSourceResponse(item),
    SalesforceMarketingCloudSourceResponse item =>
      LookupActivityResponseSourceUnionAsSalesforceMarketingCloudSourceResponse(
        item,
      ),
    SalesforceServiceCloudSourceResponse item =>
      LookupActivityResponseSourceUnionAsSalesforceServiceCloudSourceResponse(
        item,
      ),
    SalesforceServiceCloudV2SourceResponse item =>
      LookupActivityResponseSourceUnionAsSalesforceServiceCloudV2SourceResponse(
        item,
      ),
    SalesforceSourceResponse item =>
      LookupActivityResponseSourceUnionAsSalesforceSourceResponse(item),
    SalesforceV2SourceResponse item =>
      LookupActivityResponseSourceUnionAsSalesforceV2SourceResponse(item),
    SapBwSourceResponse item =>
      LookupActivityResponseSourceUnionAsSapBwSourceResponse(item),
    SapCloudForCustomerSourceResponse item =>
      LookupActivityResponseSourceUnionAsSapCloudForCustomerSourceResponse(
        item,
      ),
    SapEccSourceResponse item =>
      LookupActivityResponseSourceUnionAsSapEccSourceResponse(item),
    SapHanaSourceResponse item =>
      LookupActivityResponseSourceUnionAsSapHanaSourceResponse(item),
    SapOdpSourceResponse item =>
      LookupActivityResponseSourceUnionAsSapOdpSourceResponse(item),
    SapOpenHubSourceResponse item =>
      LookupActivityResponseSourceUnionAsSapOpenHubSourceResponse(item),
    SapTableSourceResponse item =>
      LookupActivityResponseSourceUnionAsSapTableSourceResponse(item),
    ServiceNowSourceResponse item =>
      LookupActivityResponseSourceUnionAsServiceNowSourceResponse(item),
    ServiceNowV2SourceResponse item =>
      LookupActivityResponseSourceUnionAsServiceNowV2SourceResponse(item),
    SharePointOnlineListSourceResponse item =>
      LookupActivityResponseSourceUnionAsSharePointOnlineListSourceResponse(
        item,
      ),
    ShopifySourceResponse item =>
      LookupActivityResponseSourceUnionAsShopifySourceResponse(item),
    SnowflakeSourceResponse item =>
      LookupActivityResponseSourceUnionAsSnowflakeSourceResponse(item),
    SnowflakeV2SourceResponse item =>
      LookupActivityResponseSourceUnionAsSnowflakeV2SourceResponse(item),
    SparkSourceResponse item =>
      LookupActivityResponseSourceUnionAsSparkSourceResponse(item),
    SqlDWSourceResponse item =>
      LookupActivityResponseSourceUnionAsSqlDWSourceResponse(item),
    SqlMISourceResponse item =>
      LookupActivityResponseSourceUnionAsSqlMISourceResponse(item),
    SqlServerSourceResponse item =>
      LookupActivityResponseSourceUnionAsSqlServerSourceResponse(item),
    SqlSourceResponse item =>
      LookupActivityResponseSourceUnionAsSqlSourceResponse(item),
    SquareSourceResponse item =>
      LookupActivityResponseSourceUnionAsSquareSourceResponse(item),
    SybaseSourceResponse item =>
      LookupActivityResponseSourceUnionAsSybaseSourceResponse(item),
    TabularSourceResponse item =>
      LookupActivityResponseSourceUnionAsTabularSourceResponse(item),
    TeradataSourceResponse item =>
      LookupActivityResponseSourceUnionAsTeradataSourceResponse(item),
    VerticaSourceResponse item =>
      LookupActivityResponseSourceUnionAsVerticaSourceResponse(item),
    WarehouseSourceResponse item =>
      LookupActivityResponseSourceUnionAsWarehouseSourceResponse(item),
    WebSourceResponse item =>
      LookupActivityResponseSourceUnionAsWebSourceResponse(item),
    XeroSourceResponse item =>
      LookupActivityResponseSourceUnionAsXeroSourceResponse(item),
    XmlSourceResponse item =>
      LookupActivityResponseSourceUnionAsXmlSourceResponse(item),
    ZohoSourceResponse item =>
      LookupActivityResponseSourceUnionAsZohoSourceResponse(item),
    Map map => pulumi.decodeObject(
      map,
      LookupActivityResponseSourceUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid LookupActivityResponseSourceUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AmazonMWSSource' =>
      LookupActivityResponseSourceUnionAsAmazonMWSSourceResponse(
        AmazonMWSSourceResponse.fromMap(map),
      ),
    'AmazonRdsForOracleSource' =>
      LookupActivityResponseSourceUnionAsAmazonRdsForOracleSourceResponse(
        AmazonRdsForOracleSourceResponse.fromMap(map),
      ),
    'AmazonRdsForSqlServerSource' =>
      LookupActivityResponseSourceUnionAsAmazonRdsForSqlServerSourceResponse(
        AmazonRdsForSqlServerSourceResponse.fromMap(map),
      ),
    'AmazonRedshiftSource' =>
      LookupActivityResponseSourceUnionAsAmazonRedshiftSourceResponse(
        AmazonRedshiftSourceResponse.fromMap(map),
      ),
    'AvroSource' => LookupActivityResponseSourceUnionAsAvroSourceResponse(
      AvroSourceResponse.fromMap(map),
    ),
    'AzureBlobFSSource' =>
      LookupActivityResponseSourceUnionAsAzureBlobFSSourceResponse(
        AzureBlobFSSourceResponse.fromMap(map),
      ),
    'AzureDataExplorerSource' =>
      LookupActivityResponseSourceUnionAsAzureDataExplorerSourceResponse(
        AzureDataExplorerSourceResponse.fromMap(map),
      ),
    'AzureDataLakeStoreSource' =>
      LookupActivityResponseSourceUnionAsAzureDataLakeStoreSourceResponse(
        AzureDataLakeStoreSourceResponse.fromMap(map),
      ),
    'AzureDatabricksDeltaLakeSource' =>
      LookupActivityResponseSourceUnionAsAzureDatabricksDeltaLakeSourceResponse(
        AzureDatabricksDeltaLakeSourceResponse.fromMap(map),
      ),
    'AzureMariaDBSource' =>
      LookupActivityResponseSourceUnionAsAzureMariaDBSourceResponse(
        AzureMariaDBSourceResponse.fromMap(map),
      ),
    'AzureMySqlSource' =>
      LookupActivityResponseSourceUnionAsAzureMySqlSourceResponse(
        AzureMySqlSourceResponse.fromMap(map),
      ),
    'AzurePostgreSqlSource' =>
      LookupActivityResponseSourceUnionAsAzurePostgreSqlSourceResponse(
        AzurePostgreSqlSourceResponse.fromMap(map),
      ),
    'AzureSqlSource' =>
      LookupActivityResponseSourceUnionAsAzureSqlSourceResponse(
        AzureSqlSourceResponse.fromMap(map),
      ),
    'AzureTableSource' =>
      LookupActivityResponseSourceUnionAsAzureTableSourceResponse(
        AzureTableSourceResponse.fromMap(map),
      ),
    'BinarySource' => LookupActivityResponseSourceUnionAsBinarySourceResponse(
      BinarySourceResponse.fromMap(map),
    ),
    'BlobSource' => LookupActivityResponseSourceUnionAsBlobSourceResponse(
      BlobSourceResponse.fromMap(map),
    ),
    'CassandraSource' =>
      LookupActivityResponseSourceUnionAsCassandraSourceResponse(
        CassandraSourceResponse.fromMap(map),
      ),
    'CommonDataServiceForAppsSource' =>
      LookupActivityResponseSourceUnionAsCommonDataServiceForAppsSourceResponse(
        CommonDataServiceForAppsSourceResponse.fromMap(map),
      ),
    'ConcurSource' => LookupActivityResponseSourceUnionAsConcurSourceResponse(
      ConcurSourceResponse.fromMap(map),
    ),
    'CosmosDbMongoDbApiSource' =>
      LookupActivityResponseSourceUnionAsCosmosDbMongoDbApiSourceResponse(
        CosmosDbMongoDbApiSourceResponse.fromMap(map),
      ),
    'CosmosDbSqlApiSource' =>
      LookupActivityResponseSourceUnionAsCosmosDbSqlApiSourceResponse(
        CosmosDbSqlApiSourceResponse.fromMap(map),
      ),
    'CouchbaseSource' =>
      LookupActivityResponseSourceUnionAsCouchbaseSourceResponse(
        CouchbaseSourceResponse.fromMap(map),
      ),
    'Db2Source' => LookupActivityResponseSourceUnionAsDb2SourceResponse(
      Db2SourceResponse.fromMap(map),
    ),
    'DelimitedTextSource' =>
      LookupActivityResponseSourceUnionAsDelimitedTextSourceResponse(
        DelimitedTextSourceResponse.fromMap(map),
      ),
    'DocumentDbCollectionSource' =>
      LookupActivityResponseSourceUnionAsDocumentDbCollectionSourceResponse(
        DocumentDbCollectionSourceResponse.fromMap(map),
      ),
    'DrillSource' => LookupActivityResponseSourceUnionAsDrillSourceResponse(
      DrillSourceResponse.fromMap(map),
    ),
    'DynamicsAXSource' =>
      LookupActivityResponseSourceUnionAsDynamicsAXSourceResponse(
        DynamicsAXSourceResponse.fromMap(map),
      ),
    'DynamicsCrmSource' =>
      LookupActivityResponseSourceUnionAsDynamicsCrmSourceResponse(
        DynamicsCrmSourceResponse.fromMap(map),
      ),
    'DynamicsSource' =>
      LookupActivityResponseSourceUnionAsDynamicsSourceResponse(
        DynamicsSourceResponse.fromMap(map),
      ),
    'EloquaSource' => LookupActivityResponseSourceUnionAsEloquaSourceResponse(
      EloquaSourceResponse.fromMap(map),
    ),
    'ExcelSource' => LookupActivityResponseSourceUnionAsExcelSourceResponse(
      ExcelSourceResponse.fromMap(map),
    ),
    'FileSystemSource' =>
      LookupActivityResponseSourceUnionAsFileSystemSourceResponse(
        FileSystemSourceResponse.fromMap(map),
      ),
    'GoogleAdWordsSource' =>
      LookupActivityResponseSourceUnionAsGoogleAdWordsSourceResponse(
        GoogleAdWordsSourceResponse.fromMap(map),
      ),
    'GoogleBigQuerySource' =>
      LookupActivityResponseSourceUnionAsGoogleBigQuerySourceResponse(
        GoogleBigQuerySourceResponse.fromMap(map),
      ),
    'GoogleBigQueryV2Source' =>
      LookupActivityResponseSourceUnionAsGoogleBigQueryV2SourceResponse(
        GoogleBigQueryV2SourceResponse.fromMap(map),
      ),
    'GreenplumSource' =>
      LookupActivityResponseSourceUnionAsGreenplumSourceResponse(
        GreenplumSourceResponse.fromMap(map),
      ),
    'HBaseSource' => LookupActivityResponseSourceUnionAsHBaseSourceResponse(
      HBaseSourceResponse.fromMap(map),
    ),
    'HdfsSource' => LookupActivityResponseSourceUnionAsHdfsSourceResponse(
      HdfsSourceResponse.fromMap(map),
    ),
    'HiveSource' => LookupActivityResponseSourceUnionAsHiveSourceResponse(
      HiveSourceResponse.fromMap(map),
    ),
    'HttpSource' => LookupActivityResponseSourceUnionAsHttpSourceResponse(
      HttpSourceResponse.fromMap(map),
    ),
    'HubspotSource' => LookupActivityResponseSourceUnionAsHubspotSourceResponse(
      HubspotSourceResponse.fromMap(map),
    ),
    'ImpalaSource' => LookupActivityResponseSourceUnionAsImpalaSourceResponse(
      ImpalaSourceResponse.fromMap(map),
    ),
    'InformixSource' =>
      LookupActivityResponseSourceUnionAsInformixSourceResponse(
        InformixSourceResponse.fromMap(map),
      ),
    'JiraSource' => LookupActivityResponseSourceUnionAsJiraSourceResponse(
      JiraSourceResponse.fromMap(map),
    ),
    'JsonSource' => LookupActivityResponseSourceUnionAsJsonSourceResponse(
      JsonSourceResponse.fromMap(map),
    ),
    'LakeHouseTableSource' =>
      LookupActivityResponseSourceUnionAsLakeHouseTableSourceResponse(
        LakeHouseTableSourceResponse.fromMap(map),
      ),
    'MagentoSource' => LookupActivityResponseSourceUnionAsMagentoSourceResponse(
      MagentoSourceResponse.fromMap(map),
    ),
    'MariaDBSource' => LookupActivityResponseSourceUnionAsMariaDBSourceResponse(
      MariaDBSourceResponse.fromMap(map),
    ),
    'MarketoSource' => LookupActivityResponseSourceUnionAsMarketoSourceResponse(
      MarketoSourceResponse.fromMap(map),
    ),
    'MicrosoftAccessSource' =>
      LookupActivityResponseSourceUnionAsMicrosoftAccessSourceResponse(
        MicrosoftAccessSourceResponse.fromMap(map),
      ),
    'MongoDbAtlasSource' =>
      LookupActivityResponseSourceUnionAsMongoDbAtlasSourceResponse(
        MongoDbAtlasSourceResponse.fromMap(map),
      ),
    'MongoDbSource' => LookupActivityResponseSourceUnionAsMongoDbSourceResponse(
      MongoDbSourceResponse.fromMap(map),
    ),
    'MongoDbV2Source' =>
      LookupActivityResponseSourceUnionAsMongoDbV2SourceResponse(
        MongoDbV2SourceResponse.fromMap(map),
      ),
    'MySqlSource' => LookupActivityResponseSourceUnionAsMySqlSourceResponse(
      MySqlSourceResponse.fromMap(map),
    ),
    'NetezzaSource' => LookupActivityResponseSourceUnionAsNetezzaSourceResponse(
      NetezzaSourceResponse.fromMap(map),
    ),
    'ODataSource' => LookupActivityResponseSourceUnionAsODataSourceResponse(
      ODataSourceResponse.fromMap(map),
    ),
    'OdbcSource' => LookupActivityResponseSourceUnionAsOdbcSourceResponse(
      OdbcSourceResponse.fromMap(map),
    ),
    'Office365Source' =>
      LookupActivityResponseSourceUnionAsOffice365SourceResponse(
        Office365SourceResponse.fromMap(map),
      ),
    'OracleServiceCloudSource' =>
      LookupActivityResponseSourceUnionAsOracleServiceCloudSourceResponse(
        OracleServiceCloudSourceResponse.fromMap(map),
      ),
    'OracleSource' => LookupActivityResponseSourceUnionAsOracleSourceResponse(
      OracleSourceResponse.fromMap(map),
    ),
    'OrcSource' => LookupActivityResponseSourceUnionAsOrcSourceResponse(
      OrcSourceResponse.fromMap(map),
    ),
    'ParquetSource' => LookupActivityResponseSourceUnionAsParquetSourceResponse(
      ParquetSourceResponse.fromMap(map),
    ),
    'PaypalSource' => LookupActivityResponseSourceUnionAsPaypalSourceResponse(
      PaypalSourceResponse.fromMap(map),
    ),
    'PhoenixSource' => LookupActivityResponseSourceUnionAsPhoenixSourceResponse(
      PhoenixSourceResponse.fromMap(map),
    ),
    'PostgreSqlSource' =>
      LookupActivityResponseSourceUnionAsPostgreSqlSourceResponse(
        PostgreSqlSourceResponse.fromMap(map),
      ),
    'PostgreSqlV2Source' =>
      LookupActivityResponseSourceUnionAsPostgreSqlV2SourceResponse(
        PostgreSqlV2SourceResponse.fromMap(map),
      ),
    'PrestoSource' => LookupActivityResponseSourceUnionAsPrestoSourceResponse(
      PrestoSourceResponse.fromMap(map),
    ),
    'QuickBooksSource' =>
      LookupActivityResponseSourceUnionAsQuickBooksSourceResponse(
        QuickBooksSourceResponse.fromMap(map),
      ),
    'RelationalSource' =>
      LookupActivityResponseSourceUnionAsRelationalSourceResponse(
        RelationalSourceResponse.fromMap(map),
      ),
    'ResponsysSource' =>
      LookupActivityResponseSourceUnionAsResponsysSourceResponse(
        ResponsysSourceResponse.fromMap(map),
      ),
    'RestSource' => LookupActivityResponseSourceUnionAsRestSourceResponse(
      RestSourceResponse.fromMap(map),
    ),
    'SalesforceMarketingCloudSource' =>
      LookupActivityResponseSourceUnionAsSalesforceMarketingCloudSourceResponse(
        SalesforceMarketingCloudSourceResponse.fromMap(map),
      ),
    'SalesforceServiceCloudSource' =>
      LookupActivityResponseSourceUnionAsSalesforceServiceCloudSourceResponse(
        SalesforceServiceCloudSourceResponse.fromMap(map),
      ),
    'SalesforceServiceCloudV2Source' =>
      LookupActivityResponseSourceUnionAsSalesforceServiceCloudV2SourceResponse(
        SalesforceServiceCloudV2SourceResponse.fromMap(map),
      ),
    'SalesforceSource' =>
      LookupActivityResponseSourceUnionAsSalesforceSourceResponse(
        SalesforceSourceResponse.fromMap(map),
      ),
    'SalesforceV2Source' =>
      LookupActivityResponseSourceUnionAsSalesforceV2SourceResponse(
        SalesforceV2SourceResponse.fromMap(map),
      ),
    'SapBwSource' => LookupActivityResponseSourceUnionAsSapBwSourceResponse(
      SapBwSourceResponse.fromMap(map),
    ),
    'SapCloudForCustomerSource' =>
      LookupActivityResponseSourceUnionAsSapCloudForCustomerSourceResponse(
        SapCloudForCustomerSourceResponse.fromMap(map),
      ),
    'SapEccSource' => LookupActivityResponseSourceUnionAsSapEccSourceResponse(
      SapEccSourceResponse.fromMap(map),
    ),
    'SapHanaSource' => LookupActivityResponseSourceUnionAsSapHanaSourceResponse(
      SapHanaSourceResponse.fromMap(map),
    ),
    'SapOdpSource' => LookupActivityResponseSourceUnionAsSapOdpSourceResponse(
      SapOdpSourceResponse.fromMap(map),
    ),
    'SapOpenHubSource' =>
      LookupActivityResponseSourceUnionAsSapOpenHubSourceResponse(
        SapOpenHubSourceResponse.fromMap(map),
      ),
    'SapTableSource' =>
      LookupActivityResponseSourceUnionAsSapTableSourceResponse(
        SapTableSourceResponse.fromMap(map),
      ),
    'ServiceNowSource' =>
      LookupActivityResponseSourceUnionAsServiceNowSourceResponse(
        ServiceNowSourceResponse.fromMap(map),
      ),
    'ServiceNowV2Source' =>
      LookupActivityResponseSourceUnionAsServiceNowV2SourceResponse(
        ServiceNowV2SourceResponse.fromMap(map),
      ),
    'SharePointOnlineListSource' =>
      LookupActivityResponseSourceUnionAsSharePointOnlineListSourceResponse(
        SharePointOnlineListSourceResponse.fromMap(map),
      ),
    'ShopifySource' => LookupActivityResponseSourceUnionAsShopifySourceResponse(
      ShopifySourceResponse.fromMap(map),
    ),
    'SnowflakeSource' =>
      LookupActivityResponseSourceUnionAsSnowflakeSourceResponse(
        SnowflakeSourceResponse.fromMap(map),
      ),
    'SnowflakeV2Source' =>
      LookupActivityResponseSourceUnionAsSnowflakeV2SourceResponse(
        SnowflakeV2SourceResponse.fromMap(map),
      ),
    'SparkSource' => LookupActivityResponseSourceUnionAsSparkSourceResponse(
      SparkSourceResponse.fromMap(map),
    ),
    'SqlDWSource' => LookupActivityResponseSourceUnionAsSqlDWSourceResponse(
      SqlDWSourceResponse.fromMap(map),
    ),
    'SqlMISource' => LookupActivityResponseSourceUnionAsSqlMISourceResponse(
      SqlMISourceResponse.fromMap(map),
    ),
    'SqlServerSource' =>
      LookupActivityResponseSourceUnionAsSqlServerSourceResponse(
        SqlServerSourceResponse.fromMap(map),
      ),
    'SqlSource' => LookupActivityResponseSourceUnionAsSqlSourceResponse(
      SqlSourceResponse.fromMap(map),
    ),
    'SquareSource' => LookupActivityResponseSourceUnionAsSquareSourceResponse(
      SquareSourceResponse.fromMap(map),
    ),
    'SybaseSource' => LookupActivityResponseSourceUnionAsSybaseSourceResponse(
      SybaseSourceResponse.fromMap(map),
    ),
    'TabularSource' => LookupActivityResponseSourceUnionAsTabularSourceResponse(
      TabularSourceResponse.fromMap(map),
    ),
    'TeradataSource' =>
      LookupActivityResponseSourceUnionAsTeradataSourceResponse(
        TeradataSourceResponse.fromMap(map),
      ),
    'VerticaSource' => LookupActivityResponseSourceUnionAsVerticaSourceResponse(
      VerticaSourceResponse.fromMap(map),
    ),
    'WarehouseSource' =>
      LookupActivityResponseSourceUnionAsWarehouseSourceResponse(
        WarehouseSourceResponse.fromMap(map),
      ),
    'WebSource' => LookupActivityResponseSourceUnionAsWebSourceResponse(
      WebSourceResponse.fromMap(map),
    ),
    'XeroSource' => LookupActivityResponseSourceUnionAsXeroSourceResponse(
      XeroSourceResponse.fromMap(map),
    ),
    'XmlSource' => LookupActivityResponseSourceUnionAsXmlSourceResponse(
      XmlSourceResponse.fromMap(map),
    ),
    'ZohoSource' => LookupActivityResponseSourceUnionAsZohoSourceResponse(
      ZohoSourceResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown LookupActivityResponseSourceUnion discriminator',
    ),
  };
}

final class const LookupActivityResponseSourceUnionAsAmazonMWSSourceResponse(
  final AmazonMWSSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AmazonMWSSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsAmazonRdsForOracleSourceResponse(
  final AmazonRdsForOracleSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonRdsForOracleSource',
    ...value.toMap(),
  };
}

final class const LookupActivityResponseSourceUnionAsAmazonRdsForSqlServerSourceResponse(
  final AmazonRdsForSqlServerSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonRdsForSqlServerSource',
    ...value.toMap(),
  };
}

final class const LookupActivityResponseSourceUnionAsAmazonRedshiftSourceResponse(
  final AmazonRedshiftSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonRedshiftSource',
    ...value.toMap(),
  };
}

final class const LookupActivityResponseSourceUnionAsAvroSourceResponse(
  final AvroSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AvroSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsAzureBlobFSSourceResponse(
  final AzureBlobFSSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobFSSource',
    ...value.toMap(),
  };
}

final class const LookupActivityResponseSourceUnionAsAzureDataExplorerSourceResponse(
  final AzureDataExplorerSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataExplorerSource',
    ...value.toMap(),
  };
}

final class const LookupActivityResponseSourceUnionAsAzureDataLakeStoreSourceResponse(
  final AzureDataLakeStoreSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataLakeStoreSource',
    ...value.toMap(),
  };
}

final class const LookupActivityResponseSourceUnionAsAzureDatabricksDeltaLakeSourceResponse(
  final AzureDatabricksDeltaLakeSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDatabricksDeltaLakeSource',
    ...value.toMap(),
  };
}

final class const LookupActivityResponseSourceUnionAsAzureMariaDBSourceResponse(
  final AzureMariaDBSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMariaDBSource',
    ...value.toMap(),
  };
}

final class const LookupActivityResponseSourceUnionAsAzureMySqlSourceResponse(
  final AzureMySqlSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMySqlSource',
    ...value.toMap(),
  };
}

final class const LookupActivityResponseSourceUnionAsAzurePostgreSqlSourceResponse(
  final AzurePostgreSqlSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzurePostgreSqlSource',
    ...value.toMap(),
  };
}

final class const LookupActivityResponseSourceUnionAsAzureSqlSourceResponse(
  final AzureSqlSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureSqlSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsAzureTableSourceResponse(
  final AzureTableSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureTableSource',
    ...value.toMap(),
  };
}

final class const LookupActivityResponseSourceUnionAsBinarySourceResponse(
  final BinarySourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'BinarySource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsBlobSourceResponse(
  final BlobSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'BlobSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsCassandraSourceResponse(
  final CassandraSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'CassandraSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsCommonDataServiceForAppsSourceResponse(
  final CommonDataServiceForAppsSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'CommonDataServiceForAppsSource',
    ...value.toMap(),
  };
}

final class const LookupActivityResponseSourceUnionAsConcurSourceResponse(
  final ConcurSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ConcurSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsCosmosDbMongoDbApiSourceResponse(
  final CosmosDbMongoDbApiSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'CosmosDbMongoDbApiSource',
    ...value.toMap(),
  };
}

final class const LookupActivityResponseSourceUnionAsCosmosDbSqlApiSourceResponse(
  final CosmosDbSqlApiSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'CosmosDbSqlApiSource',
    ...value.toMap(),
  };
}

final class const LookupActivityResponseSourceUnionAsCouchbaseSourceResponse(
  final CouchbaseSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'CouchbaseSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsDb2SourceResponse(
  final Db2SourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Db2Source', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsDelimitedTextSourceResponse(
  final DelimitedTextSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DelimitedTextSource',
    ...value.toMap(),
  };
}

final class const LookupActivityResponseSourceUnionAsDocumentDbCollectionSourceResponse(
  final DocumentDbCollectionSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DocumentDbCollectionSource',
    ...value.toMap(),
  };
}

final class const LookupActivityResponseSourceUnionAsDrillSourceResponse(
  final DrillSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'DrillSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsDynamicsAXSourceResponse(
  final DynamicsAXSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DynamicsAXSource',
    ...value.toMap(),
  };
}

final class const LookupActivityResponseSourceUnionAsDynamicsCrmSourceResponse(
  final DynamicsCrmSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DynamicsCrmSource',
    ...value.toMap(),
  };
}

final class const LookupActivityResponseSourceUnionAsDynamicsSourceResponse(
  final DynamicsSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'DynamicsSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsEloquaSourceResponse(
  final EloquaSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'EloquaSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsExcelSourceResponse(
  final ExcelSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ExcelSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsFileSystemSourceResponse(
  final FileSystemSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FileSystemSource',
    ...value.toMap(),
  };
}

final class const LookupActivityResponseSourceUnionAsGoogleAdWordsSourceResponse(
  final GoogleAdWordsSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GoogleAdWordsSource',
    ...value.toMap(),
  };
}

final class const LookupActivityResponseSourceUnionAsGoogleBigQuerySourceResponse(
  final GoogleBigQuerySourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GoogleBigQuerySource',
    ...value.toMap(),
  };
}

final class const LookupActivityResponseSourceUnionAsGoogleBigQueryV2SourceResponse(
  final GoogleBigQueryV2SourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GoogleBigQueryV2Source',
    ...value.toMap(),
  };
}

final class const LookupActivityResponseSourceUnionAsGreenplumSourceResponse(
  final GreenplumSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'GreenplumSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsHBaseSourceResponse(
  final HBaseSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HBaseSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsHdfsSourceResponse(
  final HdfsSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HdfsSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsHiveSourceResponse(
  final HiveSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HiveSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsHttpSourceResponse(
  final HttpSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HttpSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsHubspotSourceResponse(
  final HubspotSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HubspotSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsImpalaSourceResponse(
  final ImpalaSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ImpalaSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsInformixSourceResponse(
  final InformixSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'InformixSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsJiraSourceResponse(
  final JiraSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'JiraSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsJsonSourceResponse(
  final JsonSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'JsonSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsLakeHouseTableSourceResponse(
  final LakeHouseTableSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'LakeHouseTableSource',
    ...value.toMap(),
  };
}

final class const LookupActivityResponseSourceUnionAsMagentoSourceResponse(
  final MagentoSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MagentoSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsMariaDBSourceResponse(
  final MariaDBSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MariaDBSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsMarketoSourceResponse(
  final MarketoSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MarketoSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsMicrosoftAccessSourceResponse(
  final MicrosoftAccessSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'MicrosoftAccessSource',
    ...value.toMap(),
  };
}

final class const LookupActivityResponseSourceUnionAsMongoDbAtlasSourceResponse(
  final MongoDbAtlasSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'MongoDbAtlasSource',
    ...value.toMap(),
  };
}

final class const LookupActivityResponseSourceUnionAsMongoDbSourceResponse(
  final MongoDbSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MongoDbSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsMongoDbV2SourceResponse(
  final MongoDbV2SourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MongoDbV2Source', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsMySqlSourceResponse(
  final MySqlSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MySqlSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsNetezzaSourceResponse(
  final NetezzaSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'NetezzaSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsODataSourceResponse(
  final ODataSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ODataSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsOdbcSourceResponse(
  final OdbcSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'OdbcSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsOffice365SourceResponse(
  final Office365SourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Office365Source', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsOracleServiceCloudSourceResponse(
  final OracleServiceCloudSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'OracleServiceCloudSource',
    ...value.toMap(),
  };
}

final class const LookupActivityResponseSourceUnionAsOracleSourceResponse(
  final OracleSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'OracleSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsOrcSourceResponse(
  final OrcSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'OrcSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsParquetSourceResponse(
  final ParquetSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ParquetSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsPaypalSourceResponse(
  final PaypalSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'PaypalSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsPhoenixSourceResponse(
  final PhoenixSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'PhoenixSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsPostgreSqlSourceResponse(
  final PostgreSqlSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'PostgreSqlSource',
    ...value.toMap(),
  };
}

final class const LookupActivityResponseSourceUnionAsPostgreSqlV2SourceResponse(
  final PostgreSqlV2SourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'PostgreSqlV2Source',
    ...value.toMap(),
  };
}

final class const LookupActivityResponseSourceUnionAsPrestoSourceResponse(
  final PrestoSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'PrestoSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsQuickBooksSourceResponse(
  final QuickBooksSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'QuickBooksSource',
    ...value.toMap(),
  };
}

final class const LookupActivityResponseSourceUnionAsRelationalSourceResponse(
  final RelationalSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'RelationalSource',
    ...value.toMap(),
  };
}

final class const LookupActivityResponseSourceUnionAsResponsysSourceResponse(
  final ResponsysSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ResponsysSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsRestSourceResponse(
  final RestSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'RestSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsSalesforceMarketingCloudSourceResponse(
  final SalesforceMarketingCloudSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SalesforceMarketingCloudSource',
    ...value.toMap(),
  };
}

final class const LookupActivityResponseSourceUnionAsSalesforceServiceCloudSourceResponse(
  final SalesforceServiceCloudSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SalesforceServiceCloudSource',
    ...value.toMap(),
  };
}

final class const LookupActivityResponseSourceUnionAsSalesforceServiceCloudV2SourceResponse(
  final SalesforceServiceCloudV2SourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SalesforceServiceCloudV2Source',
    ...value.toMap(),
  };
}

final class const LookupActivityResponseSourceUnionAsSalesforceSourceResponse(
  final SalesforceSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SalesforceSource',
    ...value.toMap(),
  };
}

final class const LookupActivityResponseSourceUnionAsSalesforceV2SourceResponse(
  final SalesforceV2SourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SalesforceV2Source',
    ...value.toMap(),
  };
}

final class const LookupActivityResponseSourceUnionAsSapBwSourceResponse(
  final SapBwSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SapBwSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsSapCloudForCustomerSourceResponse(
  final SapCloudForCustomerSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SapCloudForCustomerSource',
    ...value.toMap(),
  };
}

final class const LookupActivityResponseSourceUnionAsSapEccSourceResponse(
  final SapEccSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SapEccSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsSapHanaSourceResponse(
  final SapHanaSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SapHanaSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsSapOdpSourceResponse(
  final SapOdpSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SapOdpSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsSapOpenHubSourceResponse(
  final SapOpenHubSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SapOpenHubSource',
    ...value.toMap(),
  };
}

final class const LookupActivityResponseSourceUnionAsSapTableSourceResponse(
  final SapTableSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SapTableSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsServiceNowSourceResponse(
  final ServiceNowSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ServiceNowSource',
    ...value.toMap(),
  };
}

final class const LookupActivityResponseSourceUnionAsServiceNowV2SourceResponse(
  final ServiceNowV2SourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ServiceNowV2Source',
    ...value.toMap(),
  };
}

final class const LookupActivityResponseSourceUnionAsSharePointOnlineListSourceResponse(
  final SharePointOnlineListSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SharePointOnlineListSource',
    ...value.toMap(),
  };
}

final class const LookupActivityResponseSourceUnionAsShopifySourceResponse(
  final ShopifySourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ShopifySource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsSnowflakeSourceResponse(
  final SnowflakeSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SnowflakeSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsSnowflakeV2SourceResponse(
  final SnowflakeV2SourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SnowflakeV2Source',
    ...value.toMap(),
  };
}

final class const LookupActivityResponseSourceUnionAsSparkSourceResponse(
  final SparkSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SparkSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsSqlDWSourceResponse(
  final SqlDWSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SqlDWSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsSqlMISourceResponse(
  final SqlMISourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SqlMISource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsSqlServerSourceResponse(
  final SqlServerSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SqlServerSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsSqlSourceResponse(
  final SqlSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SqlSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsSquareSourceResponse(
  final SquareSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SquareSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsSybaseSourceResponse(
  final SybaseSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SybaseSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsTabularSourceResponse(
  final TabularSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'TabularSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsTeradataSourceResponse(
  final TeradataSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'TeradataSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsVerticaSourceResponse(
  final VerticaSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'VerticaSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsWarehouseSourceResponse(
  final WarehouseSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'WarehouseSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsWebSourceResponse(
  final WebSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'WebSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsXeroSourceResponse(
  final XeroSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'XeroSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsXmlSourceResponse(
  final XmlSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'XmlSource', ...value.toMap()};
}

final class const LookupActivityResponseSourceUnionAsZohoSourceResponse(
  final ZohoSourceResponse value,
) extends LookupActivityResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ZohoSource', ...value.toMap()};
}
