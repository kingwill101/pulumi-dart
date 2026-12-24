import 'package:pulumi/pulumi.dart' as pulumi;

import 'activity_dependency.dart';
import 'activity_policy.dart';
import 'amazon_mwssource.dart';
import 'amazon_rds_for_oracle_source.dart';
import 'amazon_rds_for_sql_server_source.dart';
import 'amazon_redshift_source.dart';
import 'avro_source.dart';
import 'azure_blob_fssource.dart';
import 'azure_data_explorer_source.dart';
import 'azure_data_lake_store_source.dart';
import 'azure_databricks_delta_lake_source.dart';
import 'azure_maria_dbsource.dart';
import 'azure_my_sql_source.dart';
import 'azure_postgre_sql_source.dart';
import 'azure_sql_source.dart';
import 'azure_table_source.dart';
import 'binary_source.dart';
import 'blob_source.dart';
import 'cassandra_source.dart';
import 'common_data_service_for_apps_source.dart';
import 'concur_source.dart';
import 'cosmos_db_mongo_db_api_source.dart';
import 'cosmos_db_sql_api_source.dart';
import 'couchbase_source.dart';
import 'dataset_reference.dart';
import 'db2_source.dart';
import 'delimited_text_source.dart';
import 'document_db_collection_source.dart';
import 'drill_source.dart';
import 'dynamics_axsource.dart';
import 'dynamics_crm_source.dart';
import 'dynamics_source.dart';
import 'eloqua_source.dart';
import 'excel_source.dart';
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
import 'impala_source.dart';
import 'informix_source.dart';
import 'jira_source.dart';
import 'json_source.dart';
import 'lake_house_table_source.dart';
import 'linked_service_reference.dart';
import 'magento_source.dart';
import 'maria_dbsource.dart';
import 'marketo_source.dart';
import 'microsoft_access_source.dart';
import 'mongo_db_atlas_source.dart';
import 'mongo_db_source.dart';
import 'mongo_db_v2_source.dart';
import 'my_sql_source.dart';
import 'netezza_source.dart';
import 'odata_source.dart';
import 'odbc_source.dart';
import 'office365_source.dart';
import 'oracle_service_cloud_source.dart';
import 'oracle_source.dart';
import 'orc_source.dart';
import 'parquet_source.dart';
import 'paypal_source.dart';
import 'phoenix_source.dart';
import 'postgre_sql_source.dart';
import 'postgre_sql_v2_source.dart';
import 'presto_source.dart';
import 'quick_books_source.dart';
import 'relational_source.dart';
import 'responsys_source.dart';
import 'rest_source.dart';
import 'salesforce_marketing_cloud_source.dart';
import 'salesforce_service_cloud_source.dart';
import 'salesforce_service_cloud_v2_source.dart';
import 'salesforce_source.dart';
import 'salesforce_v2_source.dart';
import 'sap_bw_source.dart';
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
import 'snowflake_source.dart';
import 'snowflake_v2_source.dart';
import 'spark_source.dart';
import 'sql_dwsource.dart';
import 'sql_misource.dart';
import 'sql_server_source.dart';
import 'sql_source.dart';
import 'square_source.dart';
import 'sybase_source.dart';
import 'tabular_source.dart';
import 'teradata_source.dart';
import 'user_property.dart';
import 'vertica_source.dart';
import 'warehouse_source.dart';
import 'web_source.dart';
import 'xero_source.dart';
import 'xml_source.dart';
import 'zoho_source.dart';

/// Lookup activity.
class const LookupActivity({
  /// Lookup activity dataset reference.
  required final pulumi.Input<DatasetReference> dataset,

  /// Activity depends on condition.
  final pulumi.Input<List<ActivityDependency>?>? dependsOn,

  /// Activity description.
  final pulumi.Input<String?>? description,

  /// Whether to return first row or all rows. Default value is true. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? firstRowOnly,

  /// Linked service reference.
  final pulumi.Input<LinkedServiceReference?>? linkedServiceName,

  /// Activity name.
  required final pulumi.Input<String> name,

  /// Status result of the activity when the state is set to Inactive. This is an optional property and if not provided when the activity is inactive, the status will be Succeeded by default.
  final pulumi.Input<dynamic>? onInactiveMarkAs,

  /// Activity policy.
  final pulumi.Input<ActivityPolicy?>? policy,

  /// Dataset-specific source properties, same as copy activity source.
  required final pulumi.Input<dynamic> source,

  /// Activity state. This is an optional property and if not provided, the state will be Active by default.
  final pulumi.Input<dynamic>? state,

  /// Indicates whether to treat decimal values as strings to avoid value overflow issue. This option is enabled for SnowflakeV2 connector only. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? treatDecimalAsString,

  /// Type of activity.
  /// Expected value is 'Lookup'.
  required final pulumi.Input<String> type,

  /// Activity user properties.
  final pulumi.Input<List<UserProperty>?>? userProperties,
}) {
  /// Typed view of [source].
  pulumi.Output<LookupActivitySourceUnion> get sourceValue =>
      pulumi.decodeUnionInput<LookupActivitySourceUnion>(
        source,
        LookupActivitySourceUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataset':
          pulumi.Input.mapInputValue<DatasetReference, Map<String, dynamic>>(
            dataset,
            (value) => value.toMap(),
          ),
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
      'firstRowOnly': ?firstRowOnly,
      'linkedServiceName':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceReference,
            Map<String, dynamic>
          >(linkedServiceName, (value) => value.toMap()),
      'name': name,
      'onInactiveMarkAs': ?onInactiveMarkAs,
      'policy':
          ?pulumi.Input.mapOptionalInputValue<
            ActivityPolicy,
            Map<String, dynamic>
          >(policy, (value) => value.toMap()),
      'source': source,
      'state': ?state,
      'treatDecimalAsString': ?treatDecimalAsString,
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
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataset: pulumi.decodeObjectInput(
        map['dataset'],
        DatasetReference.fromMap,
      ),
      dependsOn: pulumi.decodeOptionalInput(
        map['dependsOn'],
        (value) => pulumi.decodeObjectList(value, ActivityDependency.fromMap),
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
        LinkedServiceReference.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      onInactiveMarkAs: pulumi.decodeOptionalInput(
        map['onInactiveMarkAs'],
        (value) => value,
      ),
      policy: pulumi.decodeOptionalObjectInput(
        map['policy'],
        ActivityPolicy.fromMap,
      ),
      source: pulumi.decodeInput(map['source'], (value) => value),
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
      treatDecimalAsString: pulumi.decodeOptionalInput(
        map['treatDecimalAsString'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userProperties: pulumi.decodeOptionalInput(
        map['userProperties'],
        (value) => pulumi.decodeObjectList(value, UserProperty.fromMap),
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class LookupActivitySourceUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    LookupActivitySourceUnion item => item,
    AmazonMWSSource item => LookupActivitySourceUnionAsAmazonMWSSource(item),
    AmazonRdsForOracleSource item =>
      LookupActivitySourceUnionAsAmazonRdsForOracleSource(item),
    AmazonRdsForSqlServerSource item =>
      LookupActivitySourceUnionAsAmazonRdsForSqlServerSource(item),
    AmazonRedshiftSource item =>
      LookupActivitySourceUnionAsAmazonRedshiftSource(item),
    AvroSource item => LookupActivitySourceUnionAsAvroSource(item),
    AzureBlobFSSource item => LookupActivitySourceUnionAsAzureBlobFSSource(
      item,
    ),
    AzureDataExplorerSource item =>
      LookupActivitySourceUnionAsAzureDataExplorerSource(item),
    AzureDataLakeStoreSource item =>
      LookupActivitySourceUnionAsAzureDataLakeStoreSource(item),
    AzureDatabricksDeltaLakeSource item =>
      LookupActivitySourceUnionAsAzureDatabricksDeltaLakeSource(item),
    AzureMariaDBSource item => LookupActivitySourceUnionAsAzureMariaDBSource(
      item,
    ),
    AzureMySqlSource item => LookupActivitySourceUnionAsAzureMySqlSource(item),
    AzurePostgreSqlSource item =>
      LookupActivitySourceUnionAsAzurePostgreSqlSource(item),
    AzureSqlSource item => LookupActivitySourceUnionAsAzureSqlSource(item),
    AzureTableSource item => LookupActivitySourceUnionAsAzureTableSource(item),
    BinarySource item => LookupActivitySourceUnionAsBinarySource(item),
    BlobSource item => LookupActivitySourceUnionAsBlobSource(item),
    CassandraSource item => LookupActivitySourceUnionAsCassandraSource(item),
    CommonDataServiceForAppsSource item =>
      LookupActivitySourceUnionAsCommonDataServiceForAppsSource(item),
    ConcurSource item => LookupActivitySourceUnionAsConcurSource(item),
    CosmosDbMongoDbApiSource item =>
      LookupActivitySourceUnionAsCosmosDbMongoDbApiSource(item),
    CosmosDbSqlApiSource item =>
      LookupActivitySourceUnionAsCosmosDbSqlApiSource(item),
    CouchbaseSource item => LookupActivitySourceUnionAsCouchbaseSource(item),
    Db2Source item => LookupActivitySourceUnionAsDb2Source(item),
    DelimitedTextSource item => LookupActivitySourceUnionAsDelimitedTextSource(
      item,
    ),
    DocumentDbCollectionSource item =>
      LookupActivitySourceUnionAsDocumentDbCollectionSource(item),
    DrillSource item => LookupActivitySourceUnionAsDrillSource(item),
    DynamicsAXSource item => LookupActivitySourceUnionAsDynamicsAXSource(item),
    DynamicsCrmSource item => LookupActivitySourceUnionAsDynamicsCrmSource(
      item,
    ),
    DynamicsSource item => LookupActivitySourceUnionAsDynamicsSource(item),
    EloquaSource item => LookupActivitySourceUnionAsEloquaSource(item),
    ExcelSource item => LookupActivitySourceUnionAsExcelSource(item),
    FileSystemSource item => LookupActivitySourceUnionAsFileSystemSource(item),
    GoogleAdWordsSource item => LookupActivitySourceUnionAsGoogleAdWordsSource(
      item,
    ),
    GoogleBigQuerySource item =>
      LookupActivitySourceUnionAsGoogleBigQuerySource(item),
    GoogleBigQueryV2Source item =>
      LookupActivitySourceUnionAsGoogleBigQueryV2Source(item),
    GreenplumSource item => LookupActivitySourceUnionAsGreenplumSource(item),
    HBaseSource item => LookupActivitySourceUnionAsHBaseSource(item),
    HdfsSource item => LookupActivitySourceUnionAsHdfsSource(item),
    HiveSource item => LookupActivitySourceUnionAsHiveSource(item),
    HttpSource item => LookupActivitySourceUnionAsHttpSource(item),
    HubspotSource item => LookupActivitySourceUnionAsHubspotSource(item),
    ImpalaSource item => LookupActivitySourceUnionAsImpalaSource(item),
    InformixSource item => LookupActivitySourceUnionAsInformixSource(item),
    JiraSource item => LookupActivitySourceUnionAsJiraSource(item),
    JsonSource item => LookupActivitySourceUnionAsJsonSource(item),
    LakeHouseTableSource item =>
      LookupActivitySourceUnionAsLakeHouseTableSource(item),
    MagentoSource item => LookupActivitySourceUnionAsMagentoSource(item),
    MariaDBSource item => LookupActivitySourceUnionAsMariaDBSource(item),
    MarketoSource item => LookupActivitySourceUnionAsMarketoSource(item),
    MicrosoftAccessSource item =>
      LookupActivitySourceUnionAsMicrosoftAccessSource(item),
    MongoDbAtlasSource item => LookupActivitySourceUnionAsMongoDbAtlasSource(
      item,
    ),
    MongoDbSource item => LookupActivitySourceUnionAsMongoDbSource(item),
    MongoDbV2Source item => LookupActivitySourceUnionAsMongoDbV2Source(item),
    MySqlSource item => LookupActivitySourceUnionAsMySqlSource(item),
    NetezzaSource item => LookupActivitySourceUnionAsNetezzaSource(item),
    ODataSource item => LookupActivitySourceUnionAsODataSource(item),
    OdbcSource item => LookupActivitySourceUnionAsOdbcSource(item),
    Office365Source item => LookupActivitySourceUnionAsOffice365Source(item),
    OracleServiceCloudSource item =>
      LookupActivitySourceUnionAsOracleServiceCloudSource(item),
    OracleSource item => LookupActivitySourceUnionAsOracleSource(item),
    OrcSource item => LookupActivitySourceUnionAsOrcSource(item),
    ParquetSource item => LookupActivitySourceUnionAsParquetSource(item),
    PaypalSource item => LookupActivitySourceUnionAsPaypalSource(item),
    PhoenixSource item => LookupActivitySourceUnionAsPhoenixSource(item),
    PostgreSqlSource item => LookupActivitySourceUnionAsPostgreSqlSource(item),
    PostgreSqlV2Source item => LookupActivitySourceUnionAsPostgreSqlV2Source(
      item,
    ),
    PrestoSource item => LookupActivitySourceUnionAsPrestoSource(item),
    QuickBooksSource item => LookupActivitySourceUnionAsQuickBooksSource(item),
    RelationalSource item => LookupActivitySourceUnionAsRelationalSource(item),
    ResponsysSource item => LookupActivitySourceUnionAsResponsysSource(item),
    RestSource item => LookupActivitySourceUnionAsRestSource(item),
    SalesforceMarketingCloudSource item =>
      LookupActivitySourceUnionAsSalesforceMarketingCloudSource(item),
    SalesforceServiceCloudSource item =>
      LookupActivitySourceUnionAsSalesforceServiceCloudSource(item),
    SalesforceServiceCloudV2Source item =>
      LookupActivitySourceUnionAsSalesforceServiceCloudV2Source(item),
    SalesforceSource item => LookupActivitySourceUnionAsSalesforceSource(item),
    SalesforceV2Source item => LookupActivitySourceUnionAsSalesforceV2Source(
      item,
    ),
    SapBwSource item => LookupActivitySourceUnionAsSapBwSource(item),
    SapCloudForCustomerSource item =>
      LookupActivitySourceUnionAsSapCloudForCustomerSource(item),
    SapEccSource item => LookupActivitySourceUnionAsSapEccSource(item),
    SapHanaSource item => LookupActivitySourceUnionAsSapHanaSource(item),
    SapOdpSource item => LookupActivitySourceUnionAsSapOdpSource(item),
    SapOpenHubSource item => LookupActivitySourceUnionAsSapOpenHubSource(item),
    SapTableSource item => LookupActivitySourceUnionAsSapTableSource(item),
    ServiceNowSource item => LookupActivitySourceUnionAsServiceNowSource(item),
    ServiceNowV2Source item => LookupActivitySourceUnionAsServiceNowV2Source(
      item,
    ),
    SharePointOnlineListSource item =>
      LookupActivitySourceUnionAsSharePointOnlineListSource(item),
    ShopifySource item => LookupActivitySourceUnionAsShopifySource(item),
    SnowflakeSource item => LookupActivitySourceUnionAsSnowflakeSource(item),
    SnowflakeV2Source item => LookupActivitySourceUnionAsSnowflakeV2Source(
      item,
    ),
    SparkSource item => LookupActivitySourceUnionAsSparkSource(item),
    SqlDWSource item => LookupActivitySourceUnionAsSqlDWSource(item),
    SqlMISource item => LookupActivitySourceUnionAsSqlMISource(item),
    SqlServerSource item => LookupActivitySourceUnionAsSqlServerSource(item),
    SqlSource item => LookupActivitySourceUnionAsSqlSource(item),
    SquareSource item => LookupActivitySourceUnionAsSquareSource(item),
    SybaseSource item => LookupActivitySourceUnionAsSybaseSource(item),
    TabularSource item => LookupActivitySourceUnionAsTabularSource(item),
    TeradataSource item => LookupActivitySourceUnionAsTeradataSource(item),
    VerticaSource item => LookupActivitySourceUnionAsVerticaSource(item),
    WarehouseSource item => LookupActivitySourceUnionAsWarehouseSource(item),
    WebSource item => LookupActivitySourceUnionAsWebSource(item),
    XeroSource item => LookupActivitySourceUnionAsXeroSource(item),
    XmlSource item => LookupActivitySourceUnionAsXmlSource(item),
    ZohoSource item => LookupActivitySourceUnionAsZohoSource(item),
    Map map => pulumi.decodeObject(map, LookupActivitySourceUnion.fromMap),
    _ => throw FormatException('Invalid LookupActivitySourceUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AmazonMWSSource' => LookupActivitySourceUnionAsAmazonMWSSource(
      AmazonMWSSource.fromMap(map),
    ),
    'AmazonRdsForOracleSource' =>
      LookupActivitySourceUnionAsAmazonRdsForOracleSource(
        AmazonRdsForOracleSource.fromMap(map),
      ),
    'AmazonRdsForSqlServerSource' =>
      LookupActivitySourceUnionAsAmazonRdsForSqlServerSource(
        AmazonRdsForSqlServerSource.fromMap(map),
      ),
    'AmazonRedshiftSource' => LookupActivitySourceUnionAsAmazonRedshiftSource(
      AmazonRedshiftSource.fromMap(map),
    ),
    'AvroSource' => LookupActivitySourceUnionAsAvroSource(
      AvroSource.fromMap(map),
    ),
    'AzureBlobFSSource' => LookupActivitySourceUnionAsAzureBlobFSSource(
      AzureBlobFSSource.fromMap(map),
    ),
    'AzureDataExplorerSource' =>
      LookupActivitySourceUnionAsAzureDataExplorerSource(
        AzureDataExplorerSource.fromMap(map),
      ),
    'AzureDataLakeStoreSource' =>
      LookupActivitySourceUnionAsAzureDataLakeStoreSource(
        AzureDataLakeStoreSource.fromMap(map),
      ),
    'AzureDatabricksDeltaLakeSource' =>
      LookupActivitySourceUnionAsAzureDatabricksDeltaLakeSource(
        AzureDatabricksDeltaLakeSource.fromMap(map),
      ),
    'AzureMariaDBSource' => LookupActivitySourceUnionAsAzureMariaDBSource(
      AzureMariaDBSource.fromMap(map),
    ),
    'AzureMySqlSource' => LookupActivitySourceUnionAsAzureMySqlSource(
      AzureMySqlSource.fromMap(map),
    ),
    'AzurePostgreSqlSource' => LookupActivitySourceUnionAsAzurePostgreSqlSource(
      AzurePostgreSqlSource.fromMap(map),
    ),
    'AzureSqlSource' => LookupActivitySourceUnionAsAzureSqlSource(
      AzureSqlSource.fromMap(map),
    ),
    'AzureTableSource' => LookupActivitySourceUnionAsAzureTableSource(
      AzureTableSource.fromMap(map),
    ),
    'BinarySource' => LookupActivitySourceUnionAsBinarySource(
      BinarySource.fromMap(map),
    ),
    'BlobSource' => LookupActivitySourceUnionAsBlobSource(
      BlobSource.fromMap(map),
    ),
    'CassandraSource' => LookupActivitySourceUnionAsCassandraSource(
      CassandraSource.fromMap(map),
    ),
    'CommonDataServiceForAppsSource' =>
      LookupActivitySourceUnionAsCommonDataServiceForAppsSource(
        CommonDataServiceForAppsSource.fromMap(map),
      ),
    'ConcurSource' => LookupActivitySourceUnionAsConcurSource(
      ConcurSource.fromMap(map),
    ),
    'CosmosDbMongoDbApiSource' =>
      LookupActivitySourceUnionAsCosmosDbMongoDbApiSource(
        CosmosDbMongoDbApiSource.fromMap(map),
      ),
    'CosmosDbSqlApiSource' => LookupActivitySourceUnionAsCosmosDbSqlApiSource(
      CosmosDbSqlApiSource.fromMap(map),
    ),
    'CouchbaseSource' => LookupActivitySourceUnionAsCouchbaseSource(
      CouchbaseSource.fromMap(map),
    ),
    'Db2Source' => LookupActivitySourceUnionAsDb2Source(Db2Source.fromMap(map)),
    'DelimitedTextSource' => LookupActivitySourceUnionAsDelimitedTextSource(
      DelimitedTextSource.fromMap(map),
    ),
    'DocumentDbCollectionSource' =>
      LookupActivitySourceUnionAsDocumentDbCollectionSource(
        DocumentDbCollectionSource.fromMap(map),
      ),
    'DrillSource' => LookupActivitySourceUnionAsDrillSource(
      DrillSource.fromMap(map),
    ),
    'DynamicsAXSource' => LookupActivitySourceUnionAsDynamicsAXSource(
      DynamicsAXSource.fromMap(map),
    ),
    'DynamicsCrmSource' => LookupActivitySourceUnionAsDynamicsCrmSource(
      DynamicsCrmSource.fromMap(map),
    ),
    'DynamicsSource' => LookupActivitySourceUnionAsDynamicsSource(
      DynamicsSource.fromMap(map),
    ),
    'EloquaSource' => LookupActivitySourceUnionAsEloquaSource(
      EloquaSource.fromMap(map),
    ),
    'ExcelSource' => LookupActivitySourceUnionAsExcelSource(
      ExcelSource.fromMap(map),
    ),
    'FileSystemSource' => LookupActivitySourceUnionAsFileSystemSource(
      FileSystemSource.fromMap(map),
    ),
    'GoogleAdWordsSource' => LookupActivitySourceUnionAsGoogleAdWordsSource(
      GoogleAdWordsSource.fromMap(map),
    ),
    'GoogleBigQuerySource' => LookupActivitySourceUnionAsGoogleBigQuerySource(
      GoogleBigQuerySource.fromMap(map),
    ),
    'GoogleBigQueryV2Source' =>
      LookupActivitySourceUnionAsGoogleBigQueryV2Source(
        GoogleBigQueryV2Source.fromMap(map),
      ),
    'GreenplumSource' => LookupActivitySourceUnionAsGreenplumSource(
      GreenplumSource.fromMap(map),
    ),
    'HBaseSource' => LookupActivitySourceUnionAsHBaseSource(
      HBaseSource.fromMap(map),
    ),
    'HdfsSource' => LookupActivitySourceUnionAsHdfsSource(
      HdfsSource.fromMap(map),
    ),
    'HiveSource' => LookupActivitySourceUnionAsHiveSource(
      HiveSource.fromMap(map),
    ),
    'HttpSource' => LookupActivitySourceUnionAsHttpSource(
      HttpSource.fromMap(map),
    ),
    'HubspotSource' => LookupActivitySourceUnionAsHubspotSource(
      HubspotSource.fromMap(map),
    ),
    'ImpalaSource' => LookupActivitySourceUnionAsImpalaSource(
      ImpalaSource.fromMap(map),
    ),
    'InformixSource' => LookupActivitySourceUnionAsInformixSource(
      InformixSource.fromMap(map),
    ),
    'JiraSource' => LookupActivitySourceUnionAsJiraSource(
      JiraSource.fromMap(map),
    ),
    'JsonSource' => LookupActivitySourceUnionAsJsonSource(
      JsonSource.fromMap(map),
    ),
    'LakeHouseTableSource' => LookupActivitySourceUnionAsLakeHouseTableSource(
      LakeHouseTableSource.fromMap(map),
    ),
    'MagentoSource' => LookupActivitySourceUnionAsMagentoSource(
      MagentoSource.fromMap(map),
    ),
    'MariaDBSource' => LookupActivitySourceUnionAsMariaDBSource(
      MariaDBSource.fromMap(map),
    ),
    'MarketoSource' => LookupActivitySourceUnionAsMarketoSource(
      MarketoSource.fromMap(map),
    ),
    'MicrosoftAccessSource' => LookupActivitySourceUnionAsMicrosoftAccessSource(
      MicrosoftAccessSource.fromMap(map),
    ),
    'MongoDbAtlasSource' => LookupActivitySourceUnionAsMongoDbAtlasSource(
      MongoDbAtlasSource.fromMap(map),
    ),
    'MongoDbSource' => LookupActivitySourceUnionAsMongoDbSource(
      MongoDbSource.fromMap(map),
    ),
    'MongoDbV2Source' => LookupActivitySourceUnionAsMongoDbV2Source(
      MongoDbV2Source.fromMap(map),
    ),
    'MySqlSource' => LookupActivitySourceUnionAsMySqlSource(
      MySqlSource.fromMap(map),
    ),
    'NetezzaSource' => LookupActivitySourceUnionAsNetezzaSource(
      NetezzaSource.fromMap(map),
    ),
    'ODataSource' => LookupActivitySourceUnionAsODataSource(
      ODataSource.fromMap(map),
    ),
    'OdbcSource' => LookupActivitySourceUnionAsOdbcSource(
      OdbcSource.fromMap(map),
    ),
    'Office365Source' => LookupActivitySourceUnionAsOffice365Source(
      Office365Source.fromMap(map),
    ),
    'OracleServiceCloudSource' =>
      LookupActivitySourceUnionAsOracleServiceCloudSource(
        OracleServiceCloudSource.fromMap(map),
      ),
    'OracleSource' => LookupActivitySourceUnionAsOracleSource(
      OracleSource.fromMap(map),
    ),
    'OrcSource' => LookupActivitySourceUnionAsOrcSource(OrcSource.fromMap(map)),
    'ParquetSource' => LookupActivitySourceUnionAsParquetSource(
      ParquetSource.fromMap(map),
    ),
    'PaypalSource' => LookupActivitySourceUnionAsPaypalSource(
      PaypalSource.fromMap(map),
    ),
    'PhoenixSource' => LookupActivitySourceUnionAsPhoenixSource(
      PhoenixSource.fromMap(map),
    ),
    'PostgreSqlSource' => LookupActivitySourceUnionAsPostgreSqlSource(
      PostgreSqlSource.fromMap(map),
    ),
    'PostgreSqlV2Source' => LookupActivitySourceUnionAsPostgreSqlV2Source(
      PostgreSqlV2Source.fromMap(map),
    ),
    'PrestoSource' => LookupActivitySourceUnionAsPrestoSource(
      PrestoSource.fromMap(map),
    ),
    'QuickBooksSource' => LookupActivitySourceUnionAsQuickBooksSource(
      QuickBooksSource.fromMap(map),
    ),
    'RelationalSource' => LookupActivitySourceUnionAsRelationalSource(
      RelationalSource.fromMap(map),
    ),
    'ResponsysSource' => LookupActivitySourceUnionAsResponsysSource(
      ResponsysSource.fromMap(map),
    ),
    'RestSource' => LookupActivitySourceUnionAsRestSource(
      RestSource.fromMap(map),
    ),
    'SalesforceMarketingCloudSource' =>
      LookupActivitySourceUnionAsSalesforceMarketingCloudSource(
        SalesforceMarketingCloudSource.fromMap(map),
      ),
    'SalesforceServiceCloudSource' =>
      LookupActivitySourceUnionAsSalesforceServiceCloudSource(
        SalesforceServiceCloudSource.fromMap(map),
      ),
    'SalesforceServiceCloudV2Source' =>
      LookupActivitySourceUnionAsSalesforceServiceCloudV2Source(
        SalesforceServiceCloudV2Source.fromMap(map),
      ),
    'SalesforceSource' => LookupActivitySourceUnionAsSalesforceSource(
      SalesforceSource.fromMap(map),
    ),
    'SalesforceV2Source' => LookupActivitySourceUnionAsSalesforceV2Source(
      SalesforceV2Source.fromMap(map),
    ),
    'SapBwSource' => LookupActivitySourceUnionAsSapBwSource(
      SapBwSource.fromMap(map),
    ),
    'SapCloudForCustomerSource' =>
      LookupActivitySourceUnionAsSapCloudForCustomerSource(
        SapCloudForCustomerSource.fromMap(map),
      ),
    'SapEccSource' => LookupActivitySourceUnionAsSapEccSource(
      SapEccSource.fromMap(map),
    ),
    'SapHanaSource' => LookupActivitySourceUnionAsSapHanaSource(
      SapHanaSource.fromMap(map),
    ),
    'SapOdpSource' => LookupActivitySourceUnionAsSapOdpSource(
      SapOdpSource.fromMap(map),
    ),
    'SapOpenHubSource' => LookupActivitySourceUnionAsSapOpenHubSource(
      SapOpenHubSource.fromMap(map),
    ),
    'SapTableSource' => LookupActivitySourceUnionAsSapTableSource(
      SapTableSource.fromMap(map),
    ),
    'ServiceNowSource' => LookupActivitySourceUnionAsServiceNowSource(
      ServiceNowSource.fromMap(map),
    ),
    'ServiceNowV2Source' => LookupActivitySourceUnionAsServiceNowV2Source(
      ServiceNowV2Source.fromMap(map),
    ),
    'SharePointOnlineListSource' =>
      LookupActivitySourceUnionAsSharePointOnlineListSource(
        SharePointOnlineListSource.fromMap(map),
      ),
    'ShopifySource' => LookupActivitySourceUnionAsShopifySource(
      ShopifySource.fromMap(map),
    ),
    'SnowflakeSource' => LookupActivitySourceUnionAsSnowflakeSource(
      SnowflakeSource.fromMap(map),
    ),
    'SnowflakeV2Source' => LookupActivitySourceUnionAsSnowflakeV2Source(
      SnowflakeV2Source.fromMap(map),
    ),
    'SparkSource' => LookupActivitySourceUnionAsSparkSource(
      SparkSource.fromMap(map),
    ),
    'SqlDWSource' => LookupActivitySourceUnionAsSqlDWSource(
      SqlDWSource.fromMap(map),
    ),
    'SqlMISource' => LookupActivitySourceUnionAsSqlMISource(
      SqlMISource.fromMap(map),
    ),
    'SqlServerSource' => LookupActivitySourceUnionAsSqlServerSource(
      SqlServerSource.fromMap(map),
    ),
    'SqlSource' => LookupActivitySourceUnionAsSqlSource(SqlSource.fromMap(map)),
    'SquareSource' => LookupActivitySourceUnionAsSquareSource(
      SquareSource.fromMap(map),
    ),
    'SybaseSource' => LookupActivitySourceUnionAsSybaseSource(
      SybaseSource.fromMap(map),
    ),
    'TabularSource' => LookupActivitySourceUnionAsTabularSource(
      TabularSource.fromMap(map),
    ),
    'TeradataSource' => LookupActivitySourceUnionAsTeradataSource(
      TeradataSource.fromMap(map),
    ),
    'VerticaSource' => LookupActivitySourceUnionAsVerticaSource(
      VerticaSource.fromMap(map),
    ),
    'WarehouseSource' => LookupActivitySourceUnionAsWarehouseSource(
      WarehouseSource.fromMap(map),
    ),
    'WebSource' => LookupActivitySourceUnionAsWebSource(WebSource.fromMap(map)),
    'XeroSource' => LookupActivitySourceUnionAsXeroSource(
      XeroSource.fromMap(map),
    ),
    'XmlSource' => LookupActivitySourceUnionAsXmlSource(XmlSource.fromMap(map)),
    'ZohoSource' => LookupActivitySourceUnionAsZohoSource(
      ZohoSource.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown LookupActivitySourceUnion discriminator',
    ),
  };
}

final class const LookupActivitySourceUnionAsAmazonMWSSource(
  final AmazonMWSSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AmazonMWSSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsAmazonRdsForOracleSource(
  final AmazonRdsForOracleSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonRdsForOracleSource',
    ...value.toMap(),
  };
}

final class const LookupActivitySourceUnionAsAmazonRdsForSqlServerSource(
  final AmazonRdsForSqlServerSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonRdsForSqlServerSource',
    ...value.toMap(),
  };
}

final class const LookupActivitySourceUnionAsAmazonRedshiftSource(
  final AmazonRedshiftSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonRedshiftSource',
    ...value.toMap(),
  };
}

final class const LookupActivitySourceUnionAsAvroSource(final AvroSource value)
    extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AvroSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsAzureBlobFSSource(
  final AzureBlobFSSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobFSSource',
    ...value.toMap(),
  };
}

final class const LookupActivitySourceUnionAsAzureDataExplorerSource(
  final AzureDataExplorerSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataExplorerSource',
    ...value.toMap(),
  };
}

final class const LookupActivitySourceUnionAsAzureDataLakeStoreSource(
  final AzureDataLakeStoreSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataLakeStoreSource',
    ...value.toMap(),
  };
}

final class const LookupActivitySourceUnionAsAzureDatabricksDeltaLakeSource(
  final AzureDatabricksDeltaLakeSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDatabricksDeltaLakeSource',
    ...value.toMap(),
  };
}

final class const LookupActivitySourceUnionAsAzureMariaDBSource(
  final AzureMariaDBSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMariaDBSource',
    ...value.toMap(),
  };
}

final class const LookupActivitySourceUnionAsAzureMySqlSource(
  final AzureMySqlSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMySqlSource',
    ...value.toMap(),
  };
}

final class const LookupActivitySourceUnionAsAzurePostgreSqlSource(
  final AzurePostgreSqlSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzurePostgreSqlSource',
    ...value.toMap(),
  };
}

final class const LookupActivitySourceUnionAsAzureSqlSource(
  final AzureSqlSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureSqlSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsAzureTableSource(
  final AzureTableSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureTableSource',
    ...value.toMap(),
  };
}

final class const LookupActivitySourceUnionAsBinarySource(
  final BinarySource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'BinarySource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsBlobSource(final BlobSource value)
    extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'BlobSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsCassandraSource(
  final CassandraSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'CassandraSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsCommonDataServiceForAppsSource(
  final CommonDataServiceForAppsSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'CommonDataServiceForAppsSource',
    ...value.toMap(),
  };
}

final class const LookupActivitySourceUnionAsConcurSource(
  final ConcurSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ConcurSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsCosmosDbMongoDbApiSource(
  final CosmosDbMongoDbApiSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'CosmosDbMongoDbApiSource',
    ...value.toMap(),
  };
}

final class const LookupActivitySourceUnionAsCosmosDbSqlApiSource(
  final CosmosDbSqlApiSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'CosmosDbSqlApiSource',
    ...value.toMap(),
  };
}

final class const LookupActivitySourceUnionAsCouchbaseSource(
  final CouchbaseSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'CouchbaseSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsDb2Source(final Db2Source value)
    extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Db2Source', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsDelimitedTextSource(
  final DelimitedTextSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DelimitedTextSource',
    ...value.toMap(),
  };
}

final class const LookupActivitySourceUnionAsDocumentDbCollectionSource(
  final DocumentDbCollectionSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DocumentDbCollectionSource',
    ...value.toMap(),
  };
}

final class const LookupActivitySourceUnionAsDrillSource(
  final DrillSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'DrillSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsDynamicsAXSource(
  final DynamicsAXSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DynamicsAXSource',
    ...value.toMap(),
  };
}

final class const LookupActivitySourceUnionAsDynamicsCrmSource(
  final DynamicsCrmSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DynamicsCrmSource',
    ...value.toMap(),
  };
}

final class const LookupActivitySourceUnionAsDynamicsSource(
  final DynamicsSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'DynamicsSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsEloquaSource(
  final EloquaSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'EloquaSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsExcelSource(
  final ExcelSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ExcelSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsFileSystemSource(
  final FileSystemSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FileSystemSource',
    ...value.toMap(),
  };
}

final class const LookupActivitySourceUnionAsGoogleAdWordsSource(
  final GoogleAdWordsSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GoogleAdWordsSource',
    ...value.toMap(),
  };
}

final class const LookupActivitySourceUnionAsGoogleBigQuerySource(
  final GoogleBigQuerySource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GoogleBigQuerySource',
    ...value.toMap(),
  };
}

final class const LookupActivitySourceUnionAsGoogleBigQueryV2Source(
  final GoogleBigQueryV2Source value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GoogleBigQueryV2Source',
    ...value.toMap(),
  };
}

final class const LookupActivitySourceUnionAsGreenplumSource(
  final GreenplumSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'GreenplumSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsHBaseSource(
  final HBaseSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HBaseSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsHdfsSource(final HdfsSource value)
    extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HdfsSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsHiveSource(final HiveSource value)
    extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HiveSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsHttpSource(final HttpSource value)
    extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HttpSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsHubspotSource(
  final HubspotSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HubspotSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsImpalaSource(
  final ImpalaSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ImpalaSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsInformixSource(
  final InformixSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'InformixSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsJiraSource(final JiraSource value)
    extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'JiraSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsJsonSource(final JsonSource value)
    extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'JsonSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsLakeHouseTableSource(
  final LakeHouseTableSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'LakeHouseTableSource',
    ...value.toMap(),
  };
}

final class const LookupActivitySourceUnionAsMagentoSource(
  final MagentoSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MagentoSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsMariaDBSource(
  final MariaDBSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MariaDBSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsMarketoSource(
  final MarketoSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MarketoSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsMicrosoftAccessSource(
  final MicrosoftAccessSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'MicrosoftAccessSource',
    ...value.toMap(),
  };
}

final class const LookupActivitySourceUnionAsMongoDbAtlasSource(
  final MongoDbAtlasSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'MongoDbAtlasSource',
    ...value.toMap(),
  };
}

final class const LookupActivitySourceUnionAsMongoDbSource(
  final MongoDbSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MongoDbSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsMongoDbV2Source(
  final MongoDbV2Source value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MongoDbV2Source', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsMySqlSource(
  final MySqlSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MySqlSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsNetezzaSource(
  final NetezzaSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'NetezzaSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsODataSource(
  final ODataSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ODataSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsOdbcSource(final OdbcSource value)
    extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'OdbcSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsOffice365Source(
  final Office365Source value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Office365Source', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsOracleServiceCloudSource(
  final OracleServiceCloudSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'OracleServiceCloudSource',
    ...value.toMap(),
  };
}

final class const LookupActivitySourceUnionAsOracleSource(
  final OracleSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'OracleSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsOrcSource(final OrcSource value)
    extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'OrcSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsParquetSource(
  final ParquetSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ParquetSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsPaypalSource(
  final PaypalSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'PaypalSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsPhoenixSource(
  final PhoenixSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'PhoenixSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsPostgreSqlSource(
  final PostgreSqlSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'PostgreSqlSource',
    ...value.toMap(),
  };
}

final class const LookupActivitySourceUnionAsPostgreSqlV2Source(
  final PostgreSqlV2Source value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'PostgreSqlV2Source',
    ...value.toMap(),
  };
}

final class const LookupActivitySourceUnionAsPrestoSource(
  final PrestoSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'PrestoSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsQuickBooksSource(
  final QuickBooksSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'QuickBooksSource',
    ...value.toMap(),
  };
}

final class const LookupActivitySourceUnionAsRelationalSource(
  final RelationalSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'RelationalSource',
    ...value.toMap(),
  };
}

final class const LookupActivitySourceUnionAsResponsysSource(
  final ResponsysSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ResponsysSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsRestSource(final RestSource value)
    extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'RestSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsSalesforceMarketingCloudSource(
  final SalesforceMarketingCloudSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SalesforceMarketingCloudSource',
    ...value.toMap(),
  };
}

final class const LookupActivitySourceUnionAsSalesforceServiceCloudSource(
  final SalesforceServiceCloudSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SalesforceServiceCloudSource',
    ...value.toMap(),
  };
}

final class const LookupActivitySourceUnionAsSalesforceServiceCloudV2Source(
  final SalesforceServiceCloudV2Source value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SalesforceServiceCloudV2Source',
    ...value.toMap(),
  };
}

final class const LookupActivitySourceUnionAsSalesforceSource(
  final SalesforceSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SalesforceSource',
    ...value.toMap(),
  };
}

final class const LookupActivitySourceUnionAsSalesforceV2Source(
  final SalesforceV2Source value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SalesforceV2Source',
    ...value.toMap(),
  };
}

final class const LookupActivitySourceUnionAsSapBwSource(
  final SapBwSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SapBwSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsSapCloudForCustomerSource(
  final SapCloudForCustomerSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SapCloudForCustomerSource',
    ...value.toMap(),
  };
}

final class const LookupActivitySourceUnionAsSapEccSource(
  final SapEccSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SapEccSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsSapHanaSource(
  final SapHanaSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SapHanaSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsSapOdpSource(
  final SapOdpSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SapOdpSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsSapOpenHubSource(
  final SapOpenHubSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SapOpenHubSource',
    ...value.toMap(),
  };
}

final class const LookupActivitySourceUnionAsSapTableSource(
  final SapTableSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SapTableSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsServiceNowSource(
  final ServiceNowSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ServiceNowSource',
    ...value.toMap(),
  };
}

final class const LookupActivitySourceUnionAsServiceNowV2Source(
  final ServiceNowV2Source value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ServiceNowV2Source',
    ...value.toMap(),
  };
}

final class const LookupActivitySourceUnionAsSharePointOnlineListSource(
  final SharePointOnlineListSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SharePointOnlineListSource',
    ...value.toMap(),
  };
}

final class const LookupActivitySourceUnionAsShopifySource(
  final ShopifySource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ShopifySource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsSnowflakeSource(
  final SnowflakeSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SnowflakeSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsSnowflakeV2Source(
  final SnowflakeV2Source value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SnowflakeV2Source',
    ...value.toMap(),
  };
}

final class const LookupActivitySourceUnionAsSparkSource(
  final SparkSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SparkSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsSqlDWSource(
  final SqlDWSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SqlDWSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsSqlMISource(
  final SqlMISource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SqlMISource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsSqlServerSource(
  final SqlServerSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SqlServerSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsSqlSource(final SqlSource value)
    extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SqlSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsSquareSource(
  final SquareSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SquareSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsSybaseSource(
  final SybaseSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SybaseSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsTabularSource(
  final TabularSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'TabularSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsTeradataSource(
  final TeradataSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'TeradataSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsVerticaSource(
  final VerticaSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'VerticaSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsWarehouseSource(
  final WarehouseSource value,
) extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'WarehouseSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsWebSource(final WebSource value)
    extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'WebSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsXeroSource(final XeroSource value)
    extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'XeroSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsXmlSource(final XmlSource value)
    extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'XmlSource', ...value.toMap()};
}

final class const LookupActivitySourceUnionAsZohoSource(final ZohoSource value)
    extends LookupActivitySourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ZohoSource', ...value.toMap()};
}
