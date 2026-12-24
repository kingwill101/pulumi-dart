import 'package:pulumi/pulumi.dart' as pulumi;

import 'amazon_mwslinked_service.dart';
import 'amazon_rds_for_oracle_linked_service.dart';
import 'amazon_rds_for_sql_server_linked_service.dart';
import 'amazon_redshift_linked_service.dart';
import 'amazon_s3_compatible_linked_service.dart';
import 'amazon_s3_linked_service.dart';
import 'app_figures_linked_service.dart';
import 'asana_linked_service.dart';
import 'azure_batch_linked_service.dart';
import 'azure_blob_fslinked_service.dart';
import 'azure_blob_storage_linked_service.dart';
import 'azure_data_explorer_linked_service.dart';
import 'azure_data_lake_analytics_linked_service.dart';
import 'azure_data_lake_store_linked_service.dart';
import 'azure_databricks_delta_lake_linked_service.dart';
import 'azure_databricks_linked_service.dart';
import 'azure_file_storage_linked_service.dart';
import 'azure_function_linked_service.dart';
import 'azure_key_vault_linked_service.dart';
import 'azure_maria_dblinked_service.dart';
import 'azure_mllinked_service.dart';
import 'azure_mlservice_linked_service.dart';
import 'azure_my_sql_linked_service.dart';
import 'azure_postgre_sql_linked_service.dart';
import 'azure_search_linked_service.dart';
import 'azure_sql_database_linked_service.dart';
import 'azure_sql_dwlinked_service.dart';
import 'azure_sql_milinked_service.dart';
import 'azure_storage_linked_service.dart';
import 'azure_synapse_artifacts_linked_service.dart';
import 'azure_table_storage_linked_service.dart';
import 'cassandra_linked_service.dart';
import 'common_data_service_for_apps_linked_service.dart';
import 'concur_linked_service.dart';
import 'cosmos_db_linked_service.dart';
import 'cosmos_db_mongo_db_api_linked_service.dart';
import 'couchbase_linked_service.dart';
import 'custom_data_source_linked_service.dart';
import 'dataworld_linked_service.dart';
import 'db2_linked_service.dart';
import 'drill_linked_service.dart';
import 'dynamics_axlinked_service.dart';
import 'dynamics_crm_linked_service.dart';
import 'dynamics_linked_service.dart';
import 'eloqua_linked_service.dart';
import 'file_server_linked_service.dart';
import 'ftp_server_linked_service.dart';
import 'google_ad_words_linked_service.dart';
import 'google_big_query_linked_service.dart';
import 'google_big_query_v2_linked_service.dart';
import 'google_cloud_storage_linked_service.dart';
import 'google_sheets_linked_service.dart';
import 'greenplum_linked_service.dart';
import 'hbase_linked_service.dart';
import 'hdfs_linked_service.dart';
import 'hdinsight_linked_service.dart';
import 'hdinsight_on_demand_linked_service.dart';
import 'hive_linked_service.dart';
import 'http_linked_service.dart';
import 'hubspot_linked_service.dart';
import 'impala_linked_service.dart';
import 'informix_linked_service.dart';
import 'jira_linked_service.dart';
import 'lake_house_linked_service.dart';
import 'magento_linked_service.dart';
import 'maria_dblinked_service.dart';
import 'marketo_linked_service.dart';
import 'microsoft_access_linked_service.dart';
import 'mongo_db_atlas_linked_service.dart';
import 'mongo_db_linked_service.dart';
import 'mongo_db_v2_linked_service.dart';
import 'my_sql_linked_service.dart';
import 'netezza_linked_service.dart';
import 'odata_linked_service.dart';
import 'odbc_linked_service.dart';
import 'office365_linked_service.dart';
import 'oracle_cloud_storage_linked_service.dart';
import 'oracle_linked_service.dart';
import 'oracle_service_cloud_linked_service.dart';
import 'paypal_linked_service.dart';
import 'phoenix_linked_service.dart';
import 'postgre_sql_linked_service.dart';
import 'postgre_sql_v2_linked_service.dart';
import 'presto_linked_service.dart';
import 'quick_books_linked_service.dart';
import 'quickbase_linked_service.dart';
import 'responsys_linked_service.dart';
import 'rest_service_linked_service.dart';
import 'salesforce_linked_service.dart';
import 'salesforce_marketing_cloud_linked_service.dart';
import 'salesforce_service_cloud_linked_service.dart';
import 'salesforce_service_cloud_v2_linked_service.dart';
import 'salesforce_v2_linked_service.dart';
import 'sap_bwlinked_service.dart';
import 'sap_cloud_for_customer_linked_service.dart';
import 'sap_ecc_linked_service.dart';
import 'sap_hana_linked_service.dart';
import 'sap_odp_linked_service.dart';
import 'sap_open_hub_linked_service.dart';
import 'sap_table_linked_service.dart';
import 'service_now_linked_service.dart';
import 'service_now_v2_linked_service.dart';
import 'sftp_server_linked_service.dart';
import 'share_point_online_list_linked_service.dart';
import 'shopify_linked_service.dart';
import 'smartsheet_linked_service.dart';
import 'snowflake_linked_service.dart';
import 'snowflake_v2_linked_service.dart';
import 'spark_linked_service.dart';
import 'sql_server_linked_service.dart';
import 'square_linked_service.dart';
import 'sybase_linked_service.dart';
import 'team_desk_linked_service.dart';
import 'teradata_linked_service.dart';
import 'twilio_linked_service.dart';
import 'vertica_linked_service.dart';
import 'warehouse_linked_service.dart';
import 'web_linked_service.dart';
import 'xero_linked_service.dart';
import 'zendesk_linked_service.dart';
import 'zoho_linked_service.dart';

/// {@template pulumi_datafactory_linked_service_args_doc}
/// The set of arguments for LinkedService.
/// {@endtemplate}
/// {@macro pulumi_datafactory_linked_service_args_doc}
class const LinkedServiceArgs({
  /// The factory name.
  required final pulumi.Input<String> factoryName,

  /// The linked service name.
  final pulumi.Input<String?>? linkedServiceName,

  /// Properties of linked service.
  required final pulumi.Input<dynamic> properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  /// Typed view of [properties].
  pulumi.Output<LinkedServiceArgsPropertiesUnion> get propertiesValue =>
      pulumi.decodeUnionInput<LinkedServiceArgsPropertiesUnion>(
        properties,
        LinkedServiceArgsPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'factoryName': factoryName,
      'linkedServiceName': ?linkedServiceName,
      'properties': properties,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      factoryName: pulumi.decodeInput(map['factoryName'], pulumi.decodeString),
      linkedServiceName: pulumi.decodeOptionalInput(
        map['linkedServiceName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeInput(map['properties'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class LinkedServiceArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    LinkedServiceArgsPropertiesUnion item => item,
    AmazonMWSLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsAmazonMWSLinkedService(item),
    AmazonRdsForOracleLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsAmazonRdsForOracleLinkedService(item),
    AmazonRdsForSqlServerLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsAmazonRdsForSqlServerLinkedService(
        item,
      ),
    AmazonRedshiftLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsAmazonRedshiftLinkedService(item),
    AmazonS3LinkedService item =>
      LinkedServiceArgsPropertiesUnionAsAmazonS3LinkedService(item),
    AmazonS3CompatibleLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsAmazonS3CompatibleLinkedService(item),
    AppFiguresLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsAppFiguresLinkedService(item),
    AsanaLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsAsanaLinkedService(item),
    AzureBatchLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsAzureBatchLinkedService(item),
    AzureBlobFSLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsAzureBlobFSLinkedService(item),
    AzureBlobStorageLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsAzureBlobStorageLinkedService(item),
    AzureDataExplorerLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsAzureDataExplorerLinkedService(item),
    AzureDataLakeAnalyticsLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsAzureDataLakeAnalyticsLinkedService(
        item,
      ),
    AzureDataLakeStoreLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsAzureDataLakeStoreLinkedService(item),
    AzureDatabricksLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsAzureDatabricksLinkedService(item),
    AzureDatabricksDeltaLakeLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsAzureDatabricksDeltaLakeLinkedService(
        item,
      ),
    AzureFileStorageLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsAzureFileStorageLinkedService(item),
    AzureFunctionLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsAzureFunctionLinkedService(item),
    AzureKeyVaultLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsAzureKeyVaultLinkedService(item),
    AzureMLLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsAzureMLLinkedService(item),
    AzureMLServiceLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsAzureMLServiceLinkedService(item),
    AzureMariaDBLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsAzureMariaDBLinkedService(item),
    AzureMySqlLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsAzureMySqlLinkedService(item),
    AzurePostgreSqlLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsAzurePostgreSqlLinkedService(item),
    AzureSearchLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsAzureSearchLinkedService(item),
    AzureSqlDWLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsAzureSqlDWLinkedService(item),
    AzureSqlDatabaseLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsAzureSqlDatabaseLinkedService(item),
    AzureSqlMILinkedService item =>
      LinkedServiceArgsPropertiesUnionAsAzureSqlMILinkedService(item),
    AzureStorageLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsAzureStorageLinkedService(item),
    AzureSynapseArtifactsLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsAzureSynapseArtifactsLinkedService(
        item,
      ),
    AzureTableStorageLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsAzureTableStorageLinkedService(item),
    CassandraLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsCassandraLinkedService(item),
    CommonDataServiceForAppsLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsCommonDataServiceForAppsLinkedService(
        item,
      ),
    ConcurLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsConcurLinkedService(item),
    CosmosDbLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsCosmosDbLinkedService(item),
    CosmosDbMongoDbApiLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsCosmosDbMongoDbApiLinkedService(item),
    CouchbaseLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsCouchbaseLinkedService(item),
    CustomDataSourceLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsCustomDataSourceLinkedService(item),
    DataworldLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsDataworldLinkedService(item),
    Db2LinkedService item => LinkedServiceArgsPropertiesUnionAsDb2LinkedService(
      item,
    ),
    DrillLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsDrillLinkedService(item),
    DynamicsLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsDynamicsLinkedService(item),
    DynamicsAXLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsDynamicsAXLinkedService(item),
    DynamicsCrmLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsDynamicsCrmLinkedService(item),
    EloquaLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsEloquaLinkedService(item),
    FileServerLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsFileServerLinkedService(item),
    FtpServerLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsFtpServerLinkedService(item),
    GoogleAdWordsLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsGoogleAdWordsLinkedService(item),
    GoogleBigQueryLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsGoogleBigQueryLinkedService(item),
    GoogleBigQueryV2LinkedService item =>
      LinkedServiceArgsPropertiesUnionAsGoogleBigQueryV2LinkedService(item),
    GoogleCloudStorageLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsGoogleCloudStorageLinkedService(item),
    GoogleSheetsLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsGoogleSheetsLinkedService(item),
    GreenplumLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsGreenplumLinkedService(item),
    HBaseLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsHBaseLinkedService(item),
    HDInsightLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsHDInsightLinkedService(item),
    HDInsightOnDemandLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsHDInsightOnDemandLinkedService(item),
    HdfsLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsHdfsLinkedService(item),
    HiveLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsHiveLinkedService(item),
    HttpLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsHttpLinkedService(item),
    HubspotLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsHubspotLinkedService(item),
    ImpalaLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsImpalaLinkedService(item),
    InformixLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsInformixLinkedService(item),
    JiraLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsJiraLinkedService(item),
    LakeHouseLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsLakeHouseLinkedService(item),
    MagentoLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsMagentoLinkedService(item),
    MariaDBLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsMariaDBLinkedService(item),
    MarketoLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsMarketoLinkedService(item),
    MicrosoftAccessLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsMicrosoftAccessLinkedService(item),
    MongoDbLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsMongoDbLinkedService(item),
    MongoDbAtlasLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsMongoDbAtlasLinkedService(item),
    MongoDbV2LinkedService item =>
      LinkedServiceArgsPropertiesUnionAsMongoDbV2LinkedService(item),
    MySqlLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsMySqlLinkedService(item),
    NetezzaLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsNetezzaLinkedService(item),
    ODataLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsODataLinkedService(item),
    OdbcLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsOdbcLinkedService(item),
    Office365LinkedService item =>
      LinkedServiceArgsPropertiesUnionAsOffice365LinkedService(item),
    OracleLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsOracleLinkedService(item),
    OracleCloudStorageLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsOracleCloudStorageLinkedService(item),
    OracleServiceCloudLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsOracleServiceCloudLinkedService(item),
    PaypalLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsPaypalLinkedService(item),
    PhoenixLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsPhoenixLinkedService(item),
    PostgreSqlLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsPostgreSqlLinkedService(item),
    PostgreSqlV2LinkedService item =>
      LinkedServiceArgsPropertiesUnionAsPostgreSqlV2LinkedService(item),
    PrestoLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsPrestoLinkedService(item),
    QuickBooksLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsQuickBooksLinkedService(item),
    QuickbaseLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsQuickbaseLinkedService(item),
    ResponsysLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsResponsysLinkedService(item),
    RestServiceLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsRestServiceLinkedService(item),
    SalesforceLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsSalesforceLinkedService(item),
    SalesforceMarketingCloudLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsSalesforceMarketingCloudLinkedService(
        item,
      ),
    SalesforceServiceCloudLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsSalesforceServiceCloudLinkedService(
        item,
      ),
    SalesforceServiceCloudV2LinkedService item =>
      LinkedServiceArgsPropertiesUnionAsSalesforceServiceCloudV2LinkedService(
        item,
      ),
    SalesforceV2LinkedService item =>
      LinkedServiceArgsPropertiesUnionAsSalesforceV2LinkedService(item),
    SapBWLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsSapBWLinkedService(item),
    SapCloudForCustomerLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsSapCloudForCustomerLinkedService(item),
    SapEccLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsSapEccLinkedService(item),
    SapHanaLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsSapHanaLinkedService(item),
    SapOdpLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsSapOdpLinkedService(item),
    SapOpenHubLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsSapOpenHubLinkedService(item),
    SapTableLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsSapTableLinkedService(item),
    ServiceNowLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsServiceNowLinkedService(item),
    ServiceNowV2LinkedService item =>
      LinkedServiceArgsPropertiesUnionAsServiceNowV2LinkedService(item),
    SftpServerLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsSftpServerLinkedService(item),
    SharePointOnlineListLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsSharePointOnlineListLinkedService(item),
    ShopifyLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsShopifyLinkedService(item),
    SmartsheetLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsSmartsheetLinkedService(item),
    SnowflakeLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsSnowflakeLinkedService(item),
    SnowflakeV2LinkedService item =>
      LinkedServiceArgsPropertiesUnionAsSnowflakeV2LinkedService(item),
    SparkLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsSparkLinkedService(item),
    SqlServerLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsSqlServerLinkedService(item),
    SquareLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsSquareLinkedService(item),
    SybaseLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsSybaseLinkedService(item),
    TeamDeskLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsTeamDeskLinkedService(item),
    TeradataLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsTeradataLinkedService(item),
    TwilioLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsTwilioLinkedService(item),
    VerticaLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsVerticaLinkedService(item),
    WarehouseLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsWarehouseLinkedService(item),
    WebLinkedService item => LinkedServiceArgsPropertiesUnionAsWebLinkedService(
      item,
    ),
    XeroLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsXeroLinkedService(item),
    ZendeskLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsZendeskLinkedService(item),
    ZohoLinkedService item =>
      LinkedServiceArgsPropertiesUnionAsZohoLinkedService(item),
    Map map => pulumi.decodeObject(
      map,
      LinkedServiceArgsPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid LinkedServiceArgsPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AmazonMWS' => LinkedServiceArgsPropertiesUnionAsAmazonMWSLinkedService(
      AmazonMWSLinkedService.fromMap(map),
    ),
    'AmazonRdsForOracle' =>
      LinkedServiceArgsPropertiesUnionAsAmazonRdsForOracleLinkedService(
        AmazonRdsForOracleLinkedService.fromMap(map),
      ),
    'AmazonRdsForSqlServer' =>
      LinkedServiceArgsPropertiesUnionAsAmazonRdsForSqlServerLinkedService(
        AmazonRdsForSqlServerLinkedService.fromMap(map),
      ),
    'AmazonRedshift' =>
      LinkedServiceArgsPropertiesUnionAsAmazonRedshiftLinkedService(
        AmazonRedshiftLinkedService.fromMap(map),
      ),
    'AmazonS3' => LinkedServiceArgsPropertiesUnionAsAmazonS3LinkedService(
      AmazonS3LinkedService.fromMap(map),
    ),
    'AmazonS3Compatible' =>
      LinkedServiceArgsPropertiesUnionAsAmazonS3CompatibleLinkedService(
        AmazonS3CompatibleLinkedService.fromMap(map),
      ),
    'AppFigures' => LinkedServiceArgsPropertiesUnionAsAppFiguresLinkedService(
      AppFiguresLinkedService.fromMap(map),
    ),
    'Asana' => LinkedServiceArgsPropertiesUnionAsAsanaLinkedService(
      AsanaLinkedService.fromMap(map),
    ),
    'AzureBatch' => LinkedServiceArgsPropertiesUnionAsAzureBatchLinkedService(
      AzureBatchLinkedService.fromMap(map),
    ),
    'AzureBlobFS' => LinkedServiceArgsPropertiesUnionAsAzureBlobFSLinkedService(
      AzureBlobFSLinkedService.fromMap(map),
    ),
    'AzureBlobStorage' =>
      LinkedServiceArgsPropertiesUnionAsAzureBlobStorageLinkedService(
        AzureBlobStorageLinkedService.fromMap(map),
      ),
    'AzureDataExplorer' =>
      LinkedServiceArgsPropertiesUnionAsAzureDataExplorerLinkedService(
        AzureDataExplorerLinkedService.fromMap(map),
      ),
    'AzureDataLakeAnalytics' =>
      LinkedServiceArgsPropertiesUnionAsAzureDataLakeAnalyticsLinkedService(
        AzureDataLakeAnalyticsLinkedService.fromMap(map),
      ),
    'AzureDataLakeStore' =>
      LinkedServiceArgsPropertiesUnionAsAzureDataLakeStoreLinkedService(
        AzureDataLakeStoreLinkedService.fromMap(map),
      ),
    'AzureDatabricks' =>
      LinkedServiceArgsPropertiesUnionAsAzureDatabricksLinkedService(
        AzureDatabricksLinkedService.fromMap(map),
      ),
    'AzureDatabricksDeltaLake' =>
      LinkedServiceArgsPropertiesUnionAsAzureDatabricksDeltaLakeLinkedService(
        AzureDatabricksDeltaLakeLinkedService.fromMap(map),
      ),
    'AzureFileStorage' =>
      LinkedServiceArgsPropertiesUnionAsAzureFileStorageLinkedService(
        AzureFileStorageLinkedService.fromMap(map),
      ),
    'AzureFunction' =>
      LinkedServiceArgsPropertiesUnionAsAzureFunctionLinkedService(
        AzureFunctionLinkedService.fromMap(map),
      ),
    'AzureKeyVault' =>
      LinkedServiceArgsPropertiesUnionAsAzureKeyVaultLinkedService(
        AzureKeyVaultLinkedService.fromMap(map),
      ),
    'AzureML' => LinkedServiceArgsPropertiesUnionAsAzureMLLinkedService(
      AzureMLLinkedService.fromMap(map),
    ),
    'AzureMLService' =>
      LinkedServiceArgsPropertiesUnionAsAzureMLServiceLinkedService(
        AzureMLServiceLinkedService.fromMap(map),
      ),
    'AzureMariaDB' =>
      LinkedServiceArgsPropertiesUnionAsAzureMariaDBLinkedService(
        AzureMariaDBLinkedService.fromMap(map),
      ),
    'AzureMySql' => LinkedServiceArgsPropertiesUnionAsAzureMySqlLinkedService(
      AzureMySqlLinkedService.fromMap(map),
    ),
    'AzurePostgreSql' =>
      LinkedServiceArgsPropertiesUnionAsAzurePostgreSqlLinkedService(
        AzurePostgreSqlLinkedService.fromMap(map),
      ),
    'AzureSearch' => LinkedServiceArgsPropertiesUnionAsAzureSearchLinkedService(
      AzureSearchLinkedService.fromMap(map),
    ),
    'AzureSqlDW' => LinkedServiceArgsPropertiesUnionAsAzureSqlDWLinkedService(
      AzureSqlDWLinkedService.fromMap(map),
    ),
    'AzureSqlDatabase' =>
      LinkedServiceArgsPropertiesUnionAsAzureSqlDatabaseLinkedService(
        AzureSqlDatabaseLinkedService.fromMap(map),
      ),
    'AzureSqlMI' => LinkedServiceArgsPropertiesUnionAsAzureSqlMILinkedService(
      AzureSqlMILinkedService.fromMap(map),
    ),
    'AzureStorage' =>
      LinkedServiceArgsPropertiesUnionAsAzureStorageLinkedService(
        AzureStorageLinkedService.fromMap(map),
      ),
    'AzureSynapseArtifacts' =>
      LinkedServiceArgsPropertiesUnionAsAzureSynapseArtifactsLinkedService(
        AzureSynapseArtifactsLinkedService.fromMap(map),
      ),
    'AzureTableStorage' =>
      LinkedServiceArgsPropertiesUnionAsAzureTableStorageLinkedService(
        AzureTableStorageLinkedService.fromMap(map),
      ),
    'Cassandra' => LinkedServiceArgsPropertiesUnionAsCassandraLinkedService(
      CassandraLinkedService.fromMap(map),
    ),
    'CommonDataServiceForApps' =>
      LinkedServiceArgsPropertiesUnionAsCommonDataServiceForAppsLinkedService(
        CommonDataServiceForAppsLinkedService.fromMap(map),
      ),
    'Concur' => LinkedServiceArgsPropertiesUnionAsConcurLinkedService(
      ConcurLinkedService.fromMap(map),
    ),
    'CosmosDb' => LinkedServiceArgsPropertiesUnionAsCosmosDbLinkedService(
      CosmosDbLinkedService.fromMap(map),
    ),
    'CosmosDbMongoDbApi' =>
      LinkedServiceArgsPropertiesUnionAsCosmosDbMongoDbApiLinkedService(
        CosmosDbMongoDbApiLinkedService.fromMap(map),
      ),
    'Couchbase' => LinkedServiceArgsPropertiesUnionAsCouchbaseLinkedService(
      CouchbaseLinkedService.fromMap(map),
    ),
    'CustomDataSource' =>
      LinkedServiceArgsPropertiesUnionAsCustomDataSourceLinkedService(
        CustomDataSourceLinkedService.fromMap(map),
      ),
    'Dataworld' => LinkedServiceArgsPropertiesUnionAsDataworldLinkedService(
      DataworldLinkedService.fromMap(map),
    ),
    'Db2' => LinkedServiceArgsPropertiesUnionAsDb2LinkedService(
      Db2LinkedService.fromMap(map),
    ),
    'Drill' => LinkedServiceArgsPropertiesUnionAsDrillLinkedService(
      DrillLinkedService.fromMap(map),
    ),
    'Dynamics' => LinkedServiceArgsPropertiesUnionAsDynamicsLinkedService(
      DynamicsLinkedService.fromMap(map),
    ),
    'DynamicsAX' => LinkedServiceArgsPropertiesUnionAsDynamicsAXLinkedService(
      DynamicsAXLinkedService.fromMap(map),
    ),
    'DynamicsCrm' => LinkedServiceArgsPropertiesUnionAsDynamicsCrmLinkedService(
      DynamicsCrmLinkedService.fromMap(map),
    ),
    'Eloqua' => LinkedServiceArgsPropertiesUnionAsEloquaLinkedService(
      EloquaLinkedService.fromMap(map),
    ),
    'FileServer' => LinkedServiceArgsPropertiesUnionAsFileServerLinkedService(
      FileServerLinkedService.fromMap(map),
    ),
    'FtpServer' => LinkedServiceArgsPropertiesUnionAsFtpServerLinkedService(
      FtpServerLinkedService.fromMap(map),
    ),
    'GoogleAdWords' =>
      LinkedServiceArgsPropertiesUnionAsGoogleAdWordsLinkedService(
        GoogleAdWordsLinkedService.fromMap(map),
      ),
    'GoogleBigQuery' =>
      LinkedServiceArgsPropertiesUnionAsGoogleBigQueryLinkedService(
        GoogleBigQueryLinkedService.fromMap(map),
      ),
    'GoogleBigQueryV2' =>
      LinkedServiceArgsPropertiesUnionAsGoogleBigQueryV2LinkedService(
        GoogleBigQueryV2LinkedService.fromMap(map),
      ),
    'GoogleCloudStorage' =>
      LinkedServiceArgsPropertiesUnionAsGoogleCloudStorageLinkedService(
        GoogleCloudStorageLinkedService.fromMap(map),
      ),
    'GoogleSheets' =>
      LinkedServiceArgsPropertiesUnionAsGoogleSheetsLinkedService(
        GoogleSheetsLinkedService.fromMap(map),
      ),
    'Greenplum' => LinkedServiceArgsPropertiesUnionAsGreenplumLinkedService(
      GreenplumLinkedService.fromMap(map),
    ),
    'HBase' => LinkedServiceArgsPropertiesUnionAsHBaseLinkedService(
      HBaseLinkedService.fromMap(map),
    ),
    'HDInsight' => LinkedServiceArgsPropertiesUnionAsHDInsightLinkedService(
      HDInsightLinkedService.fromMap(map),
    ),
    'HDInsightOnDemand' =>
      LinkedServiceArgsPropertiesUnionAsHDInsightOnDemandLinkedService(
        HDInsightOnDemandLinkedService.fromMap(map),
      ),
    'Hdfs' => LinkedServiceArgsPropertiesUnionAsHdfsLinkedService(
      HdfsLinkedService.fromMap(map),
    ),
    'Hive' => LinkedServiceArgsPropertiesUnionAsHiveLinkedService(
      HiveLinkedService.fromMap(map),
    ),
    'HttpServer' => LinkedServiceArgsPropertiesUnionAsHttpLinkedService(
      HttpLinkedService.fromMap(map),
    ),
    'Hubspot' => LinkedServiceArgsPropertiesUnionAsHubspotLinkedService(
      HubspotLinkedService.fromMap(map),
    ),
    'Impala' => LinkedServiceArgsPropertiesUnionAsImpalaLinkedService(
      ImpalaLinkedService.fromMap(map),
    ),
    'Informix' => LinkedServiceArgsPropertiesUnionAsInformixLinkedService(
      InformixLinkedService.fromMap(map),
    ),
    'Jira' => LinkedServiceArgsPropertiesUnionAsJiraLinkedService(
      JiraLinkedService.fromMap(map),
    ),
    'Lakehouse' => LinkedServiceArgsPropertiesUnionAsLakeHouseLinkedService(
      LakeHouseLinkedService.fromMap(map),
    ),
    'Magento' => LinkedServiceArgsPropertiesUnionAsMagentoLinkedService(
      MagentoLinkedService.fromMap(map),
    ),
    'MariaDB' => LinkedServiceArgsPropertiesUnionAsMariaDBLinkedService(
      MariaDBLinkedService.fromMap(map),
    ),
    'Marketo' => LinkedServiceArgsPropertiesUnionAsMarketoLinkedService(
      MarketoLinkedService.fromMap(map),
    ),
    'MicrosoftAccess' =>
      LinkedServiceArgsPropertiesUnionAsMicrosoftAccessLinkedService(
        MicrosoftAccessLinkedService.fromMap(map),
      ),
    'MongoDb' => LinkedServiceArgsPropertiesUnionAsMongoDbLinkedService(
      MongoDbLinkedService.fromMap(map),
    ),
    'MongoDbAtlas' =>
      LinkedServiceArgsPropertiesUnionAsMongoDbAtlasLinkedService(
        MongoDbAtlasLinkedService.fromMap(map),
      ),
    'MongoDbV2' => LinkedServiceArgsPropertiesUnionAsMongoDbV2LinkedService(
      MongoDbV2LinkedService.fromMap(map),
    ),
    'MySql' => LinkedServiceArgsPropertiesUnionAsMySqlLinkedService(
      MySqlLinkedService.fromMap(map),
    ),
    'Netezza' => LinkedServiceArgsPropertiesUnionAsNetezzaLinkedService(
      NetezzaLinkedService.fromMap(map),
    ),
    'OData' => LinkedServiceArgsPropertiesUnionAsODataLinkedService(
      ODataLinkedService.fromMap(map),
    ),
    'Odbc' => LinkedServiceArgsPropertiesUnionAsOdbcLinkedService(
      OdbcLinkedService.fromMap(map),
    ),
    'Office365' => LinkedServiceArgsPropertiesUnionAsOffice365LinkedService(
      Office365LinkedService.fromMap(map),
    ),
    'Oracle' => LinkedServiceArgsPropertiesUnionAsOracleLinkedService(
      OracleLinkedService.fromMap(map),
    ),
    'OracleCloudStorage' =>
      LinkedServiceArgsPropertiesUnionAsOracleCloudStorageLinkedService(
        OracleCloudStorageLinkedService.fromMap(map),
      ),
    'OracleServiceCloud' =>
      LinkedServiceArgsPropertiesUnionAsOracleServiceCloudLinkedService(
        OracleServiceCloudLinkedService.fromMap(map),
      ),
    'Paypal' => LinkedServiceArgsPropertiesUnionAsPaypalLinkedService(
      PaypalLinkedService.fromMap(map),
    ),
    'Phoenix' => LinkedServiceArgsPropertiesUnionAsPhoenixLinkedService(
      PhoenixLinkedService.fromMap(map),
    ),
    'PostgreSql' => LinkedServiceArgsPropertiesUnionAsPostgreSqlLinkedService(
      PostgreSqlLinkedService.fromMap(map),
    ),
    'PostgreSqlV2' =>
      LinkedServiceArgsPropertiesUnionAsPostgreSqlV2LinkedService(
        PostgreSqlV2LinkedService.fromMap(map),
      ),
    'Presto' => LinkedServiceArgsPropertiesUnionAsPrestoLinkedService(
      PrestoLinkedService.fromMap(map),
    ),
    'QuickBooks' => LinkedServiceArgsPropertiesUnionAsQuickBooksLinkedService(
      QuickBooksLinkedService.fromMap(map),
    ),
    'Quickbase' => LinkedServiceArgsPropertiesUnionAsQuickbaseLinkedService(
      QuickbaseLinkedService.fromMap(map),
    ),
    'Responsys' => LinkedServiceArgsPropertiesUnionAsResponsysLinkedService(
      ResponsysLinkedService.fromMap(map),
    ),
    'RestService' => LinkedServiceArgsPropertiesUnionAsRestServiceLinkedService(
      RestServiceLinkedService.fromMap(map),
    ),
    'Salesforce' => LinkedServiceArgsPropertiesUnionAsSalesforceLinkedService(
      SalesforceLinkedService.fromMap(map),
    ),
    'SalesforceMarketingCloud' =>
      LinkedServiceArgsPropertiesUnionAsSalesforceMarketingCloudLinkedService(
        SalesforceMarketingCloudLinkedService.fromMap(map),
      ),
    'SalesforceServiceCloud' =>
      LinkedServiceArgsPropertiesUnionAsSalesforceServiceCloudLinkedService(
        SalesforceServiceCloudLinkedService.fromMap(map),
      ),
    'SalesforceServiceCloudV2' =>
      LinkedServiceArgsPropertiesUnionAsSalesforceServiceCloudV2LinkedService(
        SalesforceServiceCloudV2LinkedService.fromMap(map),
      ),
    'SalesforceV2' =>
      LinkedServiceArgsPropertiesUnionAsSalesforceV2LinkedService(
        SalesforceV2LinkedService.fromMap(map),
      ),
    'SapBW' => LinkedServiceArgsPropertiesUnionAsSapBWLinkedService(
      SapBWLinkedService.fromMap(map),
    ),
    'SapCloudForCustomer' =>
      LinkedServiceArgsPropertiesUnionAsSapCloudForCustomerLinkedService(
        SapCloudForCustomerLinkedService.fromMap(map),
      ),
    'SapEcc' => LinkedServiceArgsPropertiesUnionAsSapEccLinkedService(
      SapEccLinkedService.fromMap(map),
    ),
    'SapHana' => LinkedServiceArgsPropertiesUnionAsSapHanaLinkedService(
      SapHanaLinkedService.fromMap(map),
    ),
    'SapOdp' => LinkedServiceArgsPropertiesUnionAsSapOdpLinkedService(
      SapOdpLinkedService.fromMap(map),
    ),
    'SapOpenHub' => LinkedServiceArgsPropertiesUnionAsSapOpenHubLinkedService(
      SapOpenHubLinkedService.fromMap(map),
    ),
    'SapTable' => LinkedServiceArgsPropertiesUnionAsSapTableLinkedService(
      SapTableLinkedService.fromMap(map),
    ),
    'ServiceNow' => LinkedServiceArgsPropertiesUnionAsServiceNowLinkedService(
      ServiceNowLinkedService.fromMap(map),
    ),
    'ServiceNowV2' =>
      LinkedServiceArgsPropertiesUnionAsServiceNowV2LinkedService(
        ServiceNowV2LinkedService.fromMap(map),
      ),
    'Sftp' => LinkedServiceArgsPropertiesUnionAsSftpServerLinkedService(
      SftpServerLinkedService.fromMap(map),
    ),
    'SharePointOnlineList' =>
      LinkedServiceArgsPropertiesUnionAsSharePointOnlineListLinkedService(
        SharePointOnlineListLinkedService.fromMap(map),
      ),
    'Shopify' => LinkedServiceArgsPropertiesUnionAsShopifyLinkedService(
      ShopifyLinkedService.fromMap(map),
    ),
    'Smartsheet' => LinkedServiceArgsPropertiesUnionAsSmartsheetLinkedService(
      SmartsheetLinkedService.fromMap(map),
    ),
    'Snowflake' => LinkedServiceArgsPropertiesUnionAsSnowflakeLinkedService(
      SnowflakeLinkedService.fromMap(map),
    ),
    'SnowflakeV2' => LinkedServiceArgsPropertiesUnionAsSnowflakeV2LinkedService(
      SnowflakeV2LinkedService.fromMap(map),
    ),
    'Spark' => LinkedServiceArgsPropertiesUnionAsSparkLinkedService(
      SparkLinkedService.fromMap(map),
    ),
    'SqlServer' => LinkedServiceArgsPropertiesUnionAsSqlServerLinkedService(
      SqlServerLinkedService.fromMap(map),
    ),
    'Square' => LinkedServiceArgsPropertiesUnionAsSquareLinkedService(
      SquareLinkedService.fromMap(map),
    ),
    'Sybase' => LinkedServiceArgsPropertiesUnionAsSybaseLinkedService(
      SybaseLinkedService.fromMap(map),
    ),
    'TeamDesk' => LinkedServiceArgsPropertiesUnionAsTeamDeskLinkedService(
      TeamDeskLinkedService.fromMap(map),
    ),
    'Teradata' => LinkedServiceArgsPropertiesUnionAsTeradataLinkedService(
      TeradataLinkedService.fromMap(map),
    ),
    'Twilio' => LinkedServiceArgsPropertiesUnionAsTwilioLinkedService(
      TwilioLinkedService.fromMap(map),
    ),
    'Vertica' => LinkedServiceArgsPropertiesUnionAsVerticaLinkedService(
      VerticaLinkedService.fromMap(map),
    ),
    'Warehouse' => LinkedServiceArgsPropertiesUnionAsWarehouseLinkedService(
      WarehouseLinkedService.fromMap(map),
    ),
    'Web' => LinkedServiceArgsPropertiesUnionAsWebLinkedService(
      WebLinkedService.fromMap(map),
    ),
    'Xero' => LinkedServiceArgsPropertiesUnionAsXeroLinkedService(
      XeroLinkedService.fromMap(map),
    ),
    'Zendesk' => LinkedServiceArgsPropertiesUnionAsZendeskLinkedService(
      ZendeskLinkedService.fromMap(map),
    ),
    'Zoho' => LinkedServiceArgsPropertiesUnionAsZohoLinkedService(
      ZohoLinkedService.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown LinkedServiceArgsPropertiesUnion discriminator',
    ),
  };
}

final class const LinkedServiceArgsPropertiesUnionAsAmazonMWSLinkedService(
  final AmazonMWSLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AmazonMWS', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsAmazonRdsForOracleLinkedService(
  final AmazonRdsForOracleLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonRdsForOracle',
    ...value.toMap(),
  };
}

final class const LinkedServiceArgsPropertiesUnionAsAmazonRdsForSqlServerLinkedService(
  final AmazonRdsForSqlServerLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonRdsForSqlServer',
    ...value.toMap(),
  };
}

final class const LinkedServiceArgsPropertiesUnionAsAmazonRedshiftLinkedService(
  final AmazonRedshiftLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AmazonRedshift', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsAmazonS3LinkedService(
  final AmazonS3LinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AmazonS3', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsAmazonS3CompatibleLinkedService(
  final AmazonS3CompatibleLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonS3Compatible',
    ...value.toMap(),
  };
}

final class const LinkedServiceArgsPropertiesUnionAsAppFiguresLinkedService(
  final AppFiguresLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AppFigures', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsAsanaLinkedService(
  final AsanaLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Asana', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsAzureBatchLinkedService(
  final AzureBatchLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureBatch', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsAzureBlobFSLinkedService(
  final AzureBlobFSLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureBlobFS', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsAzureBlobStorageLinkedService(
  final AzureBlobStorageLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobStorage',
    ...value.toMap(),
  };
}

final class const LinkedServiceArgsPropertiesUnionAsAzureDataExplorerLinkedService(
  final AzureDataExplorerLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataExplorer',
    ...value.toMap(),
  };
}

final class const LinkedServiceArgsPropertiesUnionAsAzureDataLakeAnalyticsLinkedService(
  final AzureDataLakeAnalyticsLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataLakeAnalytics',
    ...value.toMap(),
  };
}

final class const LinkedServiceArgsPropertiesUnionAsAzureDataLakeStoreLinkedService(
  final AzureDataLakeStoreLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataLakeStore',
    ...value.toMap(),
  };
}

final class const LinkedServiceArgsPropertiesUnionAsAzureDatabricksLinkedService(
  final AzureDatabricksLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureDatabricks', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsAzureDatabricksDeltaLakeLinkedService(
  final AzureDatabricksDeltaLakeLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDatabricksDeltaLake',
    ...value.toMap(),
  };
}

final class const LinkedServiceArgsPropertiesUnionAsAzureFileStorageLinkedService(
  final AzureFileStorageLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFileStorage',
    ...value.toMap(),
  };
}

final class const LinkedServiceArgsPropertiesUnionAsAzureFunctionLinkedService(
  final AzureFunctionLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureFunction', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsAzureKeyVaultLinkedService(
  final AzureKeyVaultLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureKeyVault', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsAzureMLLinkedService(
  final AzureMLLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureML', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsAzureMLServiceLinkedService(
  final AzureMLServiceLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureMLService', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsAzureMariaDBLinkedService(
  final AzureMariaDBLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureMariaDB', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsAzureMySqlLinkedService(
  final AzureMySqlLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureMySql', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsAzurePostgreSqlLinkedService(
  final AzurePostgreSqlLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzurePostgreSql', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsAzureSearchLinkedService(
  final AzureSearchLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureSearch', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsAzureSqlDWLinkedService(
  final AzureSqlDWLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureSqlDW', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsAzureSqlDatabaseLinkedService(
  final AzureSqlDatabaseLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureSqlDatabase',
    ...value.toMap(),
  };
}

final class const LinkedServiceArgsPropertiesUnionAsAzureSqlMILinkedService(
  final AzureSqlMILinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureSqlMI', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsAzureStorageLinkedService(
  final AzureStorageLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureStorage', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsAzureSynapseArtifactsLinkedService(
  final AzureSynapseArtifactsLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureSynapseArtifacts',
    ...value.toMap(),
  };
}

final class const LinkedServiceArgsPropertiesUnionAsAzureTableStorageLinkedService(
  final AzureTableStorageLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureTableStorage',
    ...value.toMap(),
  };
}

final class const LinkedServiceArgsPropertiesUnionAsCassandraLinkedService(
  final CassandraLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Cassandra', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsCommonDataServiceForAppsLinkedService(
  final CommonDataServiceForAppsLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'CommonDataServiceForApps',
    ...value.toMap(),
  };
}

final class const LinkedServiceArgsPropertiesUnionAsConcurLinkedService(
  final ConcurLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Concur', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsCosmosDbLinkedService(
  final CosmosDbLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'CosmosDb', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsCosmosDbMongoDbApiLinkedService(
  final CosmosDbMongoDbApiLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'CosmosDbMongoDbApi',
    ...value.toMap(),
  };
}

final class const LinkedServiceArgsPropertiesUnionAsCouchbaseLinkedService(
  final CouchbaseLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Couchbase', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsCustomDataSourceLinkedService(
  final CustomDataSourceLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'CustomDataSource',
    ...value.toMap(),
  };
}

final class const LinkedServiceArgsPropertiesUnionAsDataworldLinkedService(
  final DataworldLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Dataworld', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsDb2LinkedService(
  final Db2LinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Db2', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsDrillLinkedService(
  final DrillLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Drill', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsDynamicsLinkedService(
  final DynamicsLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Dynamics', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsDynamicsAXLinkedService(
  final DynamicsAXLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'DynamicsAX', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsDynamicsCrmLinkedService(
  final DynamicsCrmLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'DynamicsCrm', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsEloquaLinkedService(
  final EloquaLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Eloqua', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsFileServerLinkedService(
  final FileServerLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'FileServer', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsFtpServerLinkedService(
  final FtpServerLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'FtpServer', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsGoogleAdWordsLinkedService(
  final GoogleAdWordsLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'GoogleAdWords', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsGoogleBigQueryLinkedService(
  final GoogleBigQueryLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'GoogleBigQuery', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsGoogleBigQueryV2LinkedService(
  final GoogleBigQueryV2LinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GoogleBigQueryV2',
    ...value.toMap(),
  };
}

final class const LinkedServiceArgsPropertiesUnionAsGoogleCloudStorageLinkedService(
  final GoogleCloudStorageLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GoogleCloudStorage',
    ...value.toMap(),
  };
}

final class const LinkedServiceArgsPropertiesUnionAsGoogleSheetsLinkedService(
  final GoogleSheetsLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'GoogleSheets', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsGreenplumLinkedService(
  final GreenplumLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Greenplum', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsHBaseLinkedService(
  final HBaseLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HBase', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsHDInsightLinkedService(
  final HDInsightLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HDInsight', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsHDInsightOnDemandLinkedService(
  final HDInsightOnDemandLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HDInsightOnDemand',
    ...value.toMap(),
  };
}

final class const LinkedServiceArgsPropertiesUnionAsHdfsLinkedService(
  final HdfsLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Hdfs', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsHiveLinkedService(
  final HiveLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Hive', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsHttpLinkedService(
  final HttpLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HttpServer', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsHubspotLinkedService(
  final HubspotLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Hubspot', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsImpalaLinkedService(
  final ImpalaLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Impala', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsInformixLinkedService(
  final InformixLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Informix', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsJiraLinkedService(
  final JiraLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Jira', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsLakeHouseLinkedService(
  final LakeHouseLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Lakehouse', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsMagentoLinkedService(
  final MagentoLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Magento', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsMariaDBLinkedService(
  final MariaDBLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MariaDB', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsMarketoLinkedService(
  final MarketoLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Marketo', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsMicrosoftAccessLinkedService(
  final MicrosoftAccessLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MicrosoftAccess', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsMongoDbLinkedService(
  final MongoDbLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MongoDb', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsMongoDbAtlasLinkedService(
  final MongoDbAtlasLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MongoDbAtlas', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsMongoDbV2LinkedService(
  final MongoDbV2LinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MongoDbV2', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsMySqlLinkedService(
  final MySqlLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MySql', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsNetezzaLinkedService(
  final NetezzaLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Netezza', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsODataLinkedService(
  final ODataLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'OData', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsOdbcLinkedService(
  final OdbcLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Odbc', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsOffice365LinkedService(
  final Office365LinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Office365', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsOracleLinkedService(
  final OracleLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Oracle', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsOracleCloudStorageLinkedService(
  final OracleCloudStorageLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'OracleCloudStorage',
    ...value.toMap(),
  };
}

final class const LinkedServiceArgsPropertiesUnionAsOracleServiceCloudLinkedService(
  final OracleServiceCloudLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'OracleServiceCloud',
    ...value.toMap(),
  };
}

final class const LinkedServiceArgsPropertiesUnionAsPaypalLinkedService(
  final PaypalLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Paypal', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsPhoenixLinkedService(
  final PhoenixLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Phoenix', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsPostgreSqlLinkedService(
  final PostgreSqlLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'PostgreSql', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsPostgreSqlV2LinkedService(
  final PostgreSqlV2LinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'PostgreSqlV2', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsPrestoLinkedService(
  final PrestoLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Presto', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsQuickBooksLinkedService(
  final QuickBooksLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'QuickBooks', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsQuickbaseLinkedService(
  final QuickbaseLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Quickbase', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsResponsysLinkedService(
  final ResponsysLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Responsys', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsRestServiceLinkedService(
  final RestServiceLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'RestService', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsSalesforceLinkedService(
  final SalesforceLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Salesforce', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsSalesforceMarketingCloudLinkedService(
  final SalesforceMarketingCloudLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SalesforceMarketingCloud',
    ...value.toMap(),
  };
}

final class const LinkedServiceArgsPropertiesUnionAsSalesforceServiceCloudLinkedService(
  final SalesforceServiceCloudLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SalesforceServiceCloud',
    ...value.toMap(),
  };
}

final class const LinkedServiceArgsPropertiesUnionAsSalesforceServiceCloudV2LinkedService(
  final SalesforceServiceCloudV2LinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SalesforceServiceCloudV2',
    ...value.toMap(),
  };
}

final class const LinkedServiceArgsPropertiesUnionAsSalesforceV2LinkedService(
  final SalesforceV2LinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SalesforceV2', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsSapBWLinkedService(
  final SapBWLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SapBW', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsSapCloudForCustomerLinkedService(
  final SapCloudForCustomerLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SapCloudForCustomer',
    ...value.toMap(),
  };
}

final class const LinkedServiceArgsPropertiesUnionAsSapEccLinkedService(
  final SapEccLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SapEcc', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsSapHanaLinkedService(
  final SapHanaLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SapHana', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsSapOdpLinkedService(
  final SapOdpLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SapOdp', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsSapOpenHubLinkedService(
  final SapOpenHubLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SapOpenHub', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsSapTableLinkedService(
  final SapTableLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SapTable', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsServiceNowLinkedService(
  final ServiceNowLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ServiceNow', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsServiceNowV2LinkedService(
  final ServiceNowV2LinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ServiceNowV2', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsSftpServerLinkedService(
  final SftpServerLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Sftp', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsSharePointOnlineListLinkedService(
  final SharePointOnlineListLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SharePointOnlineList',
    ...value.toMap(),
  };
}

final class const LinkedServiceArgsPropertiesUnionAsShopifyLinkedService(
  final ShopifyLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Shopify', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsSmartsheetLinkedService(
  final SmartsheetLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Smartsheet', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsSnowflakeLinkedService(
  final SnowflakeLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Snowflake', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsSnowflakeV2LinkedService(
  final SnowflakeV2LinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SnowflakeV2', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsSparkLinkedService(
  final SparkLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Spark', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsSqlServerLinkedService(
  final SqlServerLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SqlServer', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsSquareLinkedService(
  final SquareLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Square', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsSybaseLinkedService(
  final SybaseLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Sybase', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsTeamDeskLinkedService(
  final TeamDeskLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'TeamDesk', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsTeradataLinkedService(
  final TeradataLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Teradata', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsTwilioLinkedService(
  final TwilioLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Twilio', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsVerticaLinkedService(
  final VerticaLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Vertica', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsWarehouseLinkedService(
  final WarehouseLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Warehouse', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsWebLinkedService(
  final WebLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Web', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsXeroLinkedService(
  final XeroLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Xero', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsZendeskLinkedService(
  final ZendeskLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Zendesk', ...value.toMap()};
}

final class const LinkedServiceArgsPropertiesUnionAsZohoLinkedService(
  final ZohoLinkedService value,
) extends LinkedServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Zoho', ...value.toMap()};
}
