import 'package:pulumi/pulumi.dart' as pulumi;

import 'amazon_mwslinked_service_response.dart';
import 'amazon_rds_for_oracle_linked_service_response.dart';
import 'amazon_rds_for_sql_server_linked_service_response.dart';
import 'amazon_redshift_linked_service_response.dart';
import 'amazon_s3_compatible_linked_service_response.dart';
import 'amazon_s3_linked_service_response.dart';
import 'app_figures_linked_service_response.dart';
import 'asana_linked_service_response.dart';
import 'azure_batch_linked_service_response.dart';
import 'azure_blob_fslinked_service_response.dart';
import 'azure_blob_storage_linked_service_response.dart';
import 'azure_data_explorer_linked_service_response.dart';
import 'azure_data_lake_analytics_linked_service_response.dart';
import 'azure_data_lake_store_linked_service_response.dart';
import 'azure_databricks_delta_lake_linked_service_response.dart';
import 'azure_databricks_linked_service_response.dart';
import 'azure_file_storage_linked_service_response.dart';
import 'azure_function_linked_service_response.dart';
import 'azure_key_vault_linked_service_response.dart';
import 'azure_maria_dblinked_service_response.dart';
import 'azure_mllinked_service_response.dart';
import 'azure_mlservice_linked_service_response.dart';
import 'azure_my_sql_linked_service_response.dart';
import 'azure_postgre_sql_linked_service_response.dart';
import 'azure_search_linked_service_response.dart';
import 'azure_sql_database_linked_service_response.dart';
import 'azure_sql_dwlinked_service_response.dart';
import 'azure_sql_milinked_service_response.dart';
import 'azure_storage_linked_service_response.dart';
import 'azure_synapse_artifacts_linked_service_response.dart';
import 'azure_table_storage_linked_service_response.dart';
import 'cassandra_linked_service_response.dart';
import 'common_data_service_for_apps_linked_service_response.dart';
import 'concur_linked_service_response.dart';
import 'cosmos_db_linked_service_response.dart';
import 'cosmos_db_mongo_db_api_linked_service_response.dart';
import 'couchbase_linked_service_response.dart';
import 'custom_data_source_linked_service_response.dart';
import 'dataworld_linked_service_response.dart';
import 'db2_linked_service_response.dart';
import 'drill_linked_service_response.dart';
import 'dynamics_axlinked_service_response.dart';
import 'dynamics_crm_linked_service_response.dart';
import 'dynamics_linked_service_response.dart';
import 'eloqua_linked_service_response.dart';
import 'file_server_linked_service_response.dart';
import 'ftp_server_linked_service_response.dart';
import 'google_ad_words_linked_service_response.dart';
import 'google_big_query_linked_service_response.dart';
import 'google_big_query_v2_linked_service_response.dart';
import 'google_cloud_storage_linked_service_response.dart';
import 'google_sheets_linked_service_response.dart';
import 'greenplum_linked_service_response.dart';
import 'hbase_linked_service_response.dart';
import 'hdfs_linked_service_response.dart';
import 'hdinsight_linked_service_response.dart';
import 'hdinsight_on_demand_linked_service_response.dart';
import 'hive_linked_service_response.dart';
import 'http_linked_service_response.dart';
import 'hubspot_linked_service_response.dart';
import 'impala_linked_service_response.dart';
import 'informix_linked_service_response.dart';
import 'jira_linked_service_response.dart';
import 'lake_house_linked_service_response.dart';
import 'magento_linked_service_response.dart';
import 'maria_dblinked_service_response.dart';
import 'marketo_linked_service_response.dart';
import 'microsoft_access_linked_service_response.dart';
import 'mongo_db_atlas_linked_service_response.dart';
import 'mongo_db_linked_service_response.dart';
import 'mongo_db_v2_linked_service_response.dart';
import 'my_sql_linked_service_response.dart';
import 'netezza_linked_service_response.dart';
import 'odata_linked_service_response.dart';
import 'odbc_linked_service_response.dart';
import 'office365_linked_service_response.dart';
import 'oracle_cloud_storage_linked_service_response.dart';
import 'oracle_linked_service_response.dart';
import 'oracle_service_cloud_linked_service_response.dart';
import 'paypal_linked_service_response.dart';
import 'phoenix_linked_service_response.dart';
import 'postgre_sql_linked_service_response.dart';
import 'postgre_sql_v2_linked_service_response.dart';
import 'presto_linked_service_response.dart';
import 'quick_books_linked_service_response.dart';
import 'quickbase_linked_service_response.dart';
import 'responsys_linked_service_response.dart';
import 'rest_service_linked_service_response.dart';
import 'salesforce_linked_service_response.dart';
import 'salesforce_marketing_cloud_linked_service_response.dart';
import 'salesforce_service_cloud_linked_service_response.dart';
import 'salesforce_service_cloud_v2_linked_service_response.dart';
import 'salesforce_v2_linked_service_response.dart';
import 'sap_bwlinked_service_response.dart';
import 'sap_cloud_for_customer_linked_service_response.dart';
import 'sap_ecc_linked_service_response.dart';
import 'sap_hana_linked_service_response.dart';
import 'sap_odp_linked_service_response.dart';
import 'sap_open_hub_linked_service_response.dart';
import 'sap_table_linked_service_response.dart';
import 'service_now_linked_service_response.dart';
import 'service_now_v2_linked_service_response.dart';
import 'sftp_server_linked_service_response.dart';
import 'share_point_online_list_linked_service_response.dart';
import 'shopify_linked_service_response.dart';
import 'smartsheet_linked_service_response.dart';
import 'snowflake_linked_service_response.dart';
import 'snowflake_v2_linked_service_response.dart';
import 'spark_linked_service_response.dart';
import 'sql_server_linked_service_response.dart';
import 'square_linked_service_response.dart';
import 'sybase_linked_service_response.dart';
import 'system_data_response.dart';
import 'team_desk_linked_service_response.dart';
import 'teradata_linked_service_response.dart';
import 'twilio_linked_service_response.dart';
import 'vertica_linked_service_response.dart';
import 'warehouse_linked_service_response.dart';
import 'web_linked_service_response.dart';
import 'xero_linked_service_response.dart';
import 'zendesk_linked_service_response.dart';
import 'zoho_linked_service_response.dart';

/// Result data returned by getLinkedService.
class const GetLinkedServiceResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// "If etag is provided in the response body, it may also be provided as a header per the normal etag convention.  Entity tags are used for comparing two or more entities from the same requested resource. HTTP/1.1 uses entity tags in the etag (section 14.19), If-Match (section 14.24), If-None-Match (section 14.26), and If-Range (section 14.27) header fields.")
  final String? etag,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// Properties of linked service.
  final dynamic properties,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  /// Typed view of [properties].
  GetLinkedServiceResultPropertiesUnion? get propertiesValue =>
      pulumi.decodeOptional(
        properties,
        GetLinkedServiceResultPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'etag': ?etag,
      'id': ?id,
      'name': ?name,
      'properties': ?properties,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptional(map['properties'], (value) => value),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class GetLinkedServiceResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetLinkedServiceResultPropertiesUnion item => item,
    AmazonMWSLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsAmazonMWSLinkedServiceResponse(
        item,
      ),
    AmazonRdsForOracleLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsAmazonRdsForOracleLinkedServiceResponse(
        item,
      ),
    AmazonRdsForSqlServerLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsAmazonRdsForSqlServerLinkedServiceResponse(
        item,
      ),
    AmazonRedshiftLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsAmazonRedshiftLinkedServiceResponse(
        item,
      ),
    AmazonS3LinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsAmazonS3LinkedServiceResponse(
        item,
      ),
    AmazonS3CompatibleLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsAmazonS3CompatibleLinkedServiceResponse(
        item,
      ),
    AppFiguresLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsAppFiguresLinkedServiceResponse(
        item,
      ),
    AsanaLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsAsanaLinkedServiceResponse(item),
    AzureBatchLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsAzureBatchLinkedServiceResponse(
        item,
      ),
    AzureBlobFSLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsAzureBlobFSLinkedServiceResponse(
        item,
      ),
    AzureBlobStorageLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsAzureBlobStorageLinkedServiceResponse(
        item,
      ),
    AzureDataExplorerLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsAzureDataExplorerLinkedServiceResponse(
        item,
      ),
    AzureDataLakeAnalyticsLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsAzureDataLakeAnalyticsLinkedServiceResponse(
        item,
      ),
    AzureDataLakeStoreLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsAzureDataLakeStoreLinkedServiceResponse(
        item,
      ),
    AzureDatabricksLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsAzureDatabricksLinkedServiceResponse(
        item,
      ),
    AzureDatabricksDeltaLakeLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsAzureDatabricksDeltaLakeLinkedServiceResponse(
        item,
      ),
    AzureFileStorageLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsAzureFileStorageLinkedServiceResponse(
        item,
      ),
    AzureFunctionLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsAzureFunctionLinkedServiceResponse(
        item,
      ),
    AzureKeyVaultLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsAzureKeyVaultLinkedServiceResponse(
        item,
      ),
    AzureMLLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsAzureMLLinkedServiceResponse(item),
    AzureMLServiceLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsAzureMLServiceLinkedServiceResponse(
        item,
      ),
    AzureMariaDBLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsAzureMariaDBLinkedServiceResponse(
        item,
      ),
    AzureMySqlLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsAzureMySqlLinkedServiceResponse(
        item,
      ),
    AzurePostgreSqlLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsAzurePostgreSqlLinkedServiceResponse(
        item,
      ),
    AzureSearchLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsAzureSearchLinkedServiceResponse(
        item,
      ),
    AzureSqlDWLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsAzureSqlDWLinkedServiceResponse(
        item,
      ),
    AzureSqlDatabaseLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsAzureSqlDatabaseLinkedServiceResponse(
        item,
      ),
    AzureSqlMILinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsAzureSqlMILinkedServiceResponse(
        item,
      ),
    AzureStorageLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsAzureStorageLinkedServiceResponse(
        item,
      ),
    AzureSynapseArtifactsLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsAzureSynapseArtifactsLinkedServiceResponse(
        item,
      ),
    AzureTableStorageLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsAzureTableStorageLinkedServiceResponse(
        item,
      ),
    CassandraLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsCassandraLinkedServiceResponse(
        item,
      ),
    CommonDataServiceForAppsLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsCommonDataServiceForAppsLinkedServiceResponse(
        item,
      ),
    ConcurLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsConcurLinkedServiceResponse(item),
    CosmosDbLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsCosmosDbLinkedServiceResponse(
        item,
      ),
    CosmosDbMongoDbApiLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsCosmosDbMongoDbApiLinkedServiceResponse(
        item,
      ),
    CouchbaseLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsCouchbaseLinkedServiceResponse(
        item,
      ),
    CustomDataSourceLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsCustomDataSourceLinkedServiceResponse(
        item,
      ),
    DataworldLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsDataworldLinkedServiceResponse(
        item,
      ),
    Db2LinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsDb2LinkedServiceResponse(item),
    DrillLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsDrillLinkedServiceResponse(item),
    DynamicsLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsDynamicsLinkedServiceResponse(
        item,
      ),
    DynamicsAXLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsDynamicsAXLinkedServiceResponse(
        item,
      ),
    DynamicsCrmLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsDynamicsCrmLinkedServiceResponse(
        item,
      ),
    EloquaLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsEloquaLinkedServiceResponse(item),
    FileServerLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsFileServerLinkedServiceResponse(
        item,
      ),
    FtpServerLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsFtpServerLinkedServiceResponse(
        item,
      ),
    GoogleAdWordsLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsGoogleAdWordsLinkedServiceResponse(
        item,
      ),
    GoogleBigQueryLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsGoogleBigQueryLinkedServiceResponse(
        item,
      ),
    GoogleBigQueryV2LinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsGoogleBigQueryV2LinkedServiceResponse(
        item,
      ),
    GoogleCloudStorageLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsGoogleCloudStorageLinkedServiceResponse(
        item,
      ),
    GoogleSheetsLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsGoogleSheetsLinkedServiceResponse(
        item,
      ),
    GreenplumLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsGreenplumLinkedServiceResponse(
        item,
      ),
    HBaseLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsHBaseLinkedServiceResponse(item),
    HDInsightLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsHDInsightLinkedServiceResponse(
        item,
      ),
    HDInsightOnDemandLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsHDInsightOnDemandLinkedServiceResponse(
        item,
      ),
    HdfsLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsHdfsLinkedServiceResponse(item),
    HiveLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsHiveLinkedServiceResponse(item),
    HttpLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsHttpLinkedServiceResponse(item),
    HubspotLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsHubspotLinkedServiceResponse(item),
    ImpalaLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsImpalaLinkedServiceResponse(item),
    InformixLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsInformixLinkedServiceResponse(
        item,
      ),
    JiraLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsJiraLinkedServiceResponse(item),
    LakeHouseLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsLakeHouseLinkedServiceResponse(
        item,
      ),
    MagentoLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsMagentoLinkedServiceResponse(item),
    MariaDBLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsMariaDBLinkedServiceResponse(item),
    MarketoLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsMarketoLinkedServiceResponse(item),
    MicrosoftAccessLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsMicrosoftAccessLinkedServiceResponse(
        item,
      ),
    MongoDbLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsMongoDbLinkedServiceResponse(item),
    MongoDbAtlasLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsMongoDbAtlasLinkedServiceResponse(
        item,
      ),
    MongoDbV2LinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsMongoDbV2LinkedServiceResponse(
        item,
      ),
    MySqlLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsMySqlLinkedServiceResponse(item),
    NetezzaLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsNetezzaLinkedServiceResponse(item),
    ODataLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsODataLinkedServiceResponse(item),
    OdbcLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsOdbcLinkedServiceResponse(item),
    Office365LinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsOffice365LinkedServiceResponse(
        item,
      ),
    OracleLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsOracleLinkedServiceResponse(item),
    OracleCloudStorageLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsOracleCloudStorageLinkedServiceResponse(
        item,
      ),
    OracleServiceCloudLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsOracleServiceCloudLinkedServiceResponse(
        item,
      ),
    PaypalLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsPaypalLinkedServiceResponse(item),
    PhoenixLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsPhoenixLinkedServiceResponse(item),
    PostgreSqlLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsPostgreSqlLinkedServiceResponse(
        item,
      ),
    PostgreSqlV2LinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsPostgreSqlV2LinkedServiceResponse(
        item,
      ),
    PrestoLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsPrestoLinkedServiceResponse(item),
    QuickBooksLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsQuickBooksLinkedServiceResponse(
        item,
      ),
    QuickbaseLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsQuickbaseLinkedServiceResponse(
        item,
      ),
    ResponsysLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsResponsysLinkedServiceResponse(
        item,
      ),
    RestServiceLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsRestServiceLinkedServiceResponse(
        item,
      ),
    SalesforceLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsSalesforceLinkedServiceResponse(
        item,
      ),
    SalesforceMarketingCloudLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsSalesforceMarketingCloudLinkedServiceResponse(
        item,
      ),
    SalesforceServiceCloudLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsSalesforceServiceCloudLinkedServiceResponse(
        item,
      ),
    SalesforceServiceCloudV2LinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsSalesforceServiceCloudV2LinkedServiceResponse(
        item,
      ),
    SalesforceV2LinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsSalesforceV2LinkedServiceResponse(
        item,
      ),
    SapBWLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsSapBWLinkedServiceResponse(item),
    SapCloudForCustomerLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsSapCloudForCustomerLinkedServiceResponse(
        item,
      ),
    SapEccLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsSapEccLinkedServiceResponse(item),
    SapHanaLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsSapHanaLinkedServiceResponse(item),
    SapOdpLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsSapOdpLinkedServiceResponse(item),
    SapOpenHubLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsSapOpenHubLinkedServiceResponse(
        item,
      ),
    SapTableLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsSapTableLinkedServiceResponse(
        item,
      ),
    ServiceNowLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsServiceNowLinkedServiceResponse(
        item,
      ),
    ServiceNowV2LinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsServiceNowV2LinkedServiceResponse(
        item,
      ),
    SftpServerLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsSftpServerLinkedServiceResponse(
        item,
      ),
    SharePointOnlineListLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsSharePointOnlineListLinkedServiceResponse(
        item,
      ),
    ShopifyLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsShopifyLinkedServiceResponse(item),
    SmartsheetLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsSmartsheetLinkedServiceResponse(
        item,
      ),
    SnowflakeLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsSnowflakeLinkedServiceResponse(
        item,
      ),
    SnowflakeV2LinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsSnowflakeV2LinkedServiceResponse(
        item,
      ),
    SparkLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsSparkLinkedServiceResponse(item),
    SqlServerLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsSqlServerLinkedServiceResponse(
        item,
      ),
    SquareLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsSquareLinkedServiceResponse(item),
    SybaseLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsSybaseLinkedServiceResponse(item),
    TeamDeskLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsTeamDeskLinkedServiceResponse(
        item,
      ),
    TeradataLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsTeradataLinkedServiceResponse(
        item,
      ),
    TwilioLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsTwilioLinkedServiceResponse(item),
    VerticaLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsVerticaLinkedServiceResponse(item),
    WarehouseLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsWarehouseLinkedServiceResponse(
        item,
      ),
    WebLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsWebLinkedServiceResponse(item),
    XeroLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsXeroLinkedServiceResponse(item),
    ZendeskLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsZendeskLinkedServiceResponse(item),
    ZohoLinkedServiceResponse item =>
      GetLinkedServiceResultPropertiesUnionAsZohoLinkedServiceResponse(item),
    Map map => pulumi.decodeObject(
      map,
      GetLinkedServiceResultPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetLinkedServiceResultPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AmazonMWS' =>
      GetLinkedServiceResultPropertiesUnionAsAmazonMWSLinkedServiceResponse(
        AmazonMWSLinkedServiceResponse.fromMap(map),
      ),
    'AmazonRdsForOracle' =>
      GetLinkedServiceResultPropertiesUnionAsAmazonRdsForOracleLinkedServiceResponse(
        AmazonRdsForOracleLinkedServiceResponse.fromMap(map),
      ),
    'AmazonRdsForSqlServer' =>
      GetLinkedServiceResultPropertiesUnionAsAmazonRdsForSqlServerLinkedServiceResponse(
        AmazonRdsForSqlServerLinkedServiceResponse.fromMap(map),
      ),
    'AmazonRedshift' =>
      GetLinkedServiceResultPropertiesUnionAsAmazonRedshiftLinkedServiceResponse(
        AmazonRedshiftLinkedServiceResponse.fromMap(map),
      ),
    'AmazonS3' =>
      GetLinkedServiceResultPropertiesUnionAsAmazonS3LinkedServiceResponse(
        AmazonS3LinkedServiceResponse.fromMap(map),
      ),
    'AmazonS3Compatible' =>
      GetLinkedServiceResultPropertiesUnionAsAmazonS3CompatibleLinkedServiceResponse(
        AmazonS3CompatibleLinkedServiceResponse.fromMap(map),
      ),
    'AppFigures' =>
      GetLinkedServiceResultPropertiesUnionAsAppFiguresLinkedServiceResponse(
        AppFiguresLinkedServiceResponse.fromMap(map),
      ),
    'Asana' =>
      GetLinkedServiceResultPropertiesUnionAsAsanaLinkedServiceResponse(
        AsanaLinkedServiceResponse.fromMap(map),
      ),
    'AzureBatch' =>
      GetLinkedServiceResultPropertiesUnionAsAzureBatchLinkedServiceResponse(
        AzureBatchLinkedServiceResponse.fromMap(map),
      ),
    'AzureBlobFS' =>
      GetLinkedServiceResultPropertiesUnionAsAzureBlobFSLinkedServiceResponse(
        AzureBlobFSLinkedServiceResponse.fromMap(map),
      ),
    'AzureBlobStorage' =>
      GetLinkedServiceResultPropertiesUnionAsAzureBlobStorageLinkedServiceResponse(
        AzureBlobStorageLinkedServiceResponse.fromMap(map),
      ),
    'AzureDataExplorer' =>
      GetLinkedServiceResultPropertiesUnionAsAzureDataExplorerLinkedServiceResponse(
        AzureDataExplorerLinkedServiceResponse.fromMap(map),
      ),
    'AzureDataLakeAnalytics' =>
      GetLinkedServiceResultPropertiesUnionAsAzureDataLakeAnalyticsLinkedServiceResponse(
        AzureDataLakeAnalyticsLinkedServiceResponse.fromMap(map),
      ),
    'AzureDataLakeStore' =>
      GetLinkedServiceResultPropertiesUnionAsAzureDataLakeStoreLinkedServiceResponse(
        AzureDataLakeStoreLinkedServiceResponse.fromMap(map),
      ),
    'AzureDatabricks' =>
      GetLinkedServiceResultPropertiesUnionAsAzureDatabricksLinkedServiceResponse(
        AzureDatabricksLinkedServiceResponse.fromMap(map),
      ),
    'AzureDatabricksDeltaLake' =>
      GetLinkedServiceResultPropertiesUnionAsAzureDatabricksDeltaLakeLinkedServiceResponse(
        AzureDatabricksDeltaLakeLinkedServiceResponse.fromMap(map),
      ),
    'AzureFileStorage' =>
      GetLinkedServiceResultPropertiesUnionAsAzureFileStorageLinkedServiceResponse(
        AzureFileStorageLinkedServiceResponse.fromMap(map),
      ),
    'AzureFunction' =>
      GetLinkedServiceResultPropertiesUnionAsAzureFunctionLinkedServiceResponse(
        AzureFunctionLinkedServiceResponse.fromMap(map),
      ),
    'AzureKeyVault' =>
      GetLinkedServiceResultPropertiesUnionAsAzureKeyVaultLinkedServiceResponse(
        AzureKeyVaultLinkedServiceResponse.fromMap(map),
      ),
    'AzureML' =>
      GetLinkedServiceResultPropertiesUnionAsAzureMLLinkedServiceResponse(
        AzureMLLinkedServiceResponse.fromMap(map),
      ),
    'AzureMLService' =>
      GetLinkedServiceResultPropertiesUnionAsAzureMLServiceLinkedServiceResponse(
        AzureMLServiceLinkedServiceResponse.fromMap(map),
      ),
    'AzureMariaDB' =>
      GetLinkedServiceResultPropertiesUnionAsAzureMariaDBLinkedServiceResponse(
        AzureMariaDBLinkedServiceResponse.fromMap(map),
      ),
    'AzureMySql' =>
      GetLinkedServiceResultPropertiesUnionAsAzureMySqlLinkedServiceResponse(
        AzureMySqlLinkedServiceResponse.fromMap(map),
      ),
    'AzurePostgreSql' =>
      GetLinkedServiceResultPropertiesUnionAsAzurePostgreSqlLinkedServiceResponse(
        AzurePostgreSqlLinkedServiceResponse.fromMap(map),
      ),
    'AzureSearch' =>
      GetLinkedServiceResultPropertiesUnionAsAzureSearchLinkedServiceResponse(
        AzureSearchLinkedServiceResponse.fromMap(map),
      ),
    'AzureSqlDW' =>
      GetLinkedServiceResultPropertiesUnionAsAzureSqlDWLinkedServiceResponse(
        AzureSqlDWLinkedServiceResponse.fromMap(map),
      ),
    'AzureSqlDatabase' =>
      GetLinkedServiceResultPropertiesUnionAsAzureSqlDatabaseLinkedServiceResponse(
        AzureSqlDatabaseLinkedServiceResponse.fromMap(map),
      ),
    'AzureSqlMI' =>
      GetLinkedServiceResultPropertiesUnionAsAzureSqlMILinkedServiceResponse(
        AzureSqlMILinkedServiceResponse.fromMap(map),
      ),
    'AzureStorage' =>
      GetLinkedServiceResultPropertiesUnionAsAzureStorageLinkedServiceResponse(
        AzureStorageLinkedServiceResponse.fromMap(map),
      ),
    'AzureSynapseArtifacts' =>
      GetLinkedServiceResultPropertiesUnionAsAzureSynapseArtifactsLinkedServiceResponse(
        AzureSynapseArtifactsLinkedServiceResponse.fromMap(map),
      ),
    'AzureTableStorage' =>
      GetLinkedServiceResultPropertiesUnionAsAzureTableStorageLinkedServiceResponse(
        AzureTableStorageLinkedServiceResponse.fromMap(map),
      ),
    'Cassandra' =>
      GetLinkedServiceResultPropertiesUnionAsCassandraLinkedServiceResponse(
        CassandraLinkedServiceResponse.fromMap(map),
      ),
    'CommonDataServiceForApps' =>
      GetLinkedServiceResultPropertiesUnionAsCommonDataServiceForAppsLinkedServiceResponse(
        CommonDataServiceForAppsLinkedServiceResponse.fromMap(map),
      ),
    'Concur' =>
      GetLinkedServiceResultPropertiesUnionAsConcurLinkedServiceResponse(
        ConcurLinkedServiceResponse.fromMap(map),
      ),
    'CosmosDb' =>
      GetLinkedServiceResultPropertiesUnionAsCosmosDbLinkedServiceResponse(
        CosmosDbLinkedServiceResponse.fromMap(map),
      ),
    'CosmosDbMongoDbApi' =>
      GetLinkedServiceResultPropertiesUnionAsCosmosDbMongoDbApiLinkedServiceResponse(
        CosmosDbMongoDbApiLinkedServiceResponse.fromMap(map),
      ),
    'Couchbase' =>
      GetLinkedServiceResultPropertiesUnionAsCouchbaseLinkedServiceResponse(
        CouchbaseLinkedServiceResponse.fromMap(map),
      ),
    'CustomDataSource' =>
      GetLinkedServiceResultPropertiesUnionAsCustomDataSourceLinkedServiceResponse(
        CustomDataSourceLinkedServiceResponse.fromMap(map),
      ),
    'Dataworld' =>
      GetLinkedServiceResultPropertiesUnionAsDataworldLinkedServiceResponse(
        DataworldLinkedServiceResponse.fromMap(map),
      ),
    'Db2' => GetLinkedServiceResultPropertiesUnionAsDb2LinkedServiceResponse(
      Db2LinkedServiceResponse.fromMap(map),
    ),
    'Drill' =>
      GetLinkedServiceResultPropertiesUnionAsDrillLinkedServiceResponse(
        DrillLinkedServiceResponse.fromMap(map),
      ),
    'Dynamics' =>
      GetLinkedServiceResultPropertiesUnionAsDynamicsLinkedServiceResponse(
        DynamicsLinkedServiceResponse.fromMap(map),
      ),
    'DynamicsAX' =>
      GetLinkedServiceResultPropertiesUnionAsDynamicsAXLinkedServiceResponse(
        DynamicsAXLinkedServiceResponse.fromMap(map),
      ),
    'DynamicsCrm' =>
      GetLinkedServiceResultPropertiesUnionAsDynamicsCrmLinkedServiceResponse(
        DynamicsCrmLinkedServiceResponse.fromMap(map),
      ),
    'Eloqua' =>
      GetLinkedServiceResultPropertiesUnionAsEloquaLinkedServiceResponse(
        EloquaLinkedServiceResponse.fromMap(map),
      ),
    'FileServer' =>
      GetLinkedServiceResultPropertiesUnionAsFileServerLinkedServiceResponse(
        FileServerLinkedServiceResponse.fromMap(map),
      ),
    'FtpServer' =>
      GetLinkedServiceResultPropertiesUnionAsFtpServerLinkedServiceResponse(
        FtpServerLinkedServiceResponse.fromMap(map),
      ),
    'GoogleAdWords' =>
      GetLinkedServiceResultPropertiesUnionAsGoogleAdWordsLinkedServiceResponse(
        GoogleAdWordsLinkedServiceResponse.fromMap(map),
      ),
    'GoogleBigQuery' =>
      GetLinkedServiceResultPropertiesUnionAsGoogleBigQueryLinkedServiceResponse(
        GoogleBigQueryLinkedServiceResponse.fromMap(map),
      ),
    'GoogleBigQueryV2' =>
      GetLinkedServiceResultPropertiesUnionAsGoogleBigQueryV2LinkedServiceResponse(
        GoogleBigQueryV2LinkedServiceResponse.fromMap(map),
      ),
    'GoogleCloudStorage' =>
      GetLinkedServiceResultPropertiesUnionAsGoogleCloudStorageLinkedServiceResponse(
        GoogleCloudStorageLinkedServiceResponse.fromMap(map),
      ),
    'GoogleSheets' =>
      GetLinkedServiceResultPropertiesUnionAsGoogleSheetsLinkedServiceResponse(
        GoogleSheetsLinkedServiceResponse.fromMap(map),
      ),
    'Greenplum' =>
      GetLinkedServiceResultPropertiesUnionAsGreenplumLinkedServiceResponse(
        GreenplumLinkedServiceResponse.fromMap(map),
      ),
    'HBase' =>
      GetLinkedServiceResultPropertiesUnionAsHBaseLinkedServiceResponse(
        HBaseLinkedServiceResponse.fromMap(map),
      ),
    'HDInsight' =>
      GetLinkedServiceResultPropertiesUnionAsHDInsightLinkedServiceResponse(
        HDInsightLinkedServiceResponse.fromMap(map),
      ),
    'HDInsightOnDemand' =>
      GetLinkedServiceResultPropertiesUnionAsHDInsightOnDemandLinkedServiceResponse(
        HDInsightOnDemandLinkedServiceResponse.fromMap(map),
      ),
    'Hdfs' => GetLinkedServiceResultPropertiesUnionAsHdfsLinkedServiceResponse(
      HdfsLinkedServiceResponse.fromMap(map),
    ),
    'Hive' => GetLinkedServiceResultPropertiesUnionAsHiveLinkedServiceResponse(
      HiveLinkedServiceResponse.fromMap(map),
    ),
    'HttpServer' =>
      GetLinkedServiceResultPropertiesUnionAsHttpLinkedServiceResponse(
        HttpLinkedServiceResponse.fromMap(map),
      ),
    'Hubspot' =>
      GetLinkedServiceResultPropertiesUnionAsHubspotLinkedServiceResponse(
        HubspotLinkedServiceResponse.fromMap(map),
      ),
    'Impala' =>
      GetLinkedServiceResultPropertiesUnionAsImpalaLinkedServiceResponse(
        ImpalaLinkedServiceResponse.fromMap(map),
      ),
    'Informix' =>
      GetLinkedServiceResultPropertiesUnionAsInformixLinkedServiceResponse(
        InformixLinkedServiceResponse.fromMap(map),
      ),
    'Jira' => GetLinkedServiceResultPropertiesUnionAsJiraLinkedServiceResponse(
      JiraLinkedServiceResponse.fromMap(map),
    ),
    'Lakehouse' =>
      GetLinkedServiceResultPropertiesUnionAsLakeHouseLinkedServiceResponse(
        LakeHouseLinkedServiceResponse.fromMap(map),
      ),
    'Magento' =>
      GetLinkedServiceResultPropertiesUnionAsMagentoLinkedServiceResponse(
        MagentoLinkedServiceResponse.fromMap(map),
      ),
    'MariaDB' =>
      GetLinkedServiceResultPropertiesUnionAsMariaDBLinkedServiceResponse(
        MariaDBLinkedServiceResponse.fromMap(map),
      ),
    'Marketo' =>
      GetLinkedServiceResultPropertiesUnionAsMarketoLinkedServiceResponse(
        MarketoLinkedServiceResponse.fromMap(map),
      ),
    'MicrosoftAccess' =>
      GetLinkedServiceResultPropertiesUnionAsMicrosoftAccessLinkedServiceResponse(
        MicrosoftAccessLinkedServiceResponse.fromMap(map),
      ),
    'MongoDb' =>
      GetLinkedServiceResultPropertiesUnionAsMongoDbLinkedServiceResponse(
        MongoDbLinkedServiceResponse.fromMap(map),
      ),
    'MongoDbAtlas' =>
      GetLinkedServiceResultPropertiesUnionAsMongoDbAtlasLinkedServiceResponse(
        MongoDbAtlasLinkedServiceResponse.fromMap(map),
      ),
    'MongoDbV2' =>
      GetLinkedServiceResultPropertiesUnionAsMongoDbV2LinkedServiceResponse(
        MongoDbV2LinkedServiceResponse.fromMap(map),
      ),
    'MySql' =>
      GetLinkedServiceResultPropertiesUnionAsMySqlLinkedServiceResponse(
        MySqlLinkedServiceResponse.fromMap(map),
      ),
    'Netezza' =>
      GetLinkedServiceResultPropertiesUnionAsNetezzaLinkedServiceResponse(
        NetezzaLinkedServiceResponse.fromMap(map),
      ),
    'OData' =>
      GetLinkedServiceResultPropertiesUnionAsODataLinkedServiceResponse(
        ODataLinkedServiceResponse.fromMap(map),
      ),
    'Odbc' => GetLinkedServiceResultPropertiesUnionAsOdbcLinkedServiceResponse(
      OdbcLinkedServiceResponse.fromMap(map),
    ),
    'Office365' =>
      GetLinkedServiceResultPropertiesUnionAsOffice365LinkedServiceResponse(
        Office365LinkedServiceResponse.fromMap(map),
      ),
    'Oracle' =>
      GetLinkedServiceResultPropertiesUnionAsOracleLinkedServiceResponse(
        OracleLinkedServiceResponse.fromMap(map),
      ),
    'OracleCloudStorage' =>
      GetLinkedServiceResultPropertiesUnionAsOracleCloudStorageLinkedServiceResponse(
        OracleCloudStorageLinkedServiceResponse.fromMap(map),
      ),
    'OracleServiceCloud' =>
      GetLinkedServiceResultPropertiesUnionAsOracleServiceCloudLinkedServiceResponse(
        OracleServiceCloudLinkedServiceResponse.fromMap(map),
      ),
    'Paypal' =>
      GetLinkedServiceResultPropertiesUnionAsPaypalLinkedServiceResponse(
        PaypalLinkedServiceResponse.fromMap(map),
      ),
    'Phoenix' =>
      GetLinkedServiceResultPropertiesUnionAsPhoenixLinkedServiceResponse(
        PhoenixLinkedServiceResponse.fromMap(map),
      ),
    'PostgreSql' =>
      GetLinkedServiceResultPropertiesUnionAsPostgreSqlLinkedServiceResponse(
        PostgreSqlLinkedServiceResponse.fromMap(map),
      ),
    'PostgreSqlV2' =>
      GetLinkedServiceResultPropertiesUnionAsPostgreSqlV2LinkedServiceResponse(
        PostgreSqlV2LinkedServiceResponse.fromMap(map),
      ),
    'Presto' =>
      GetLinkedServiceResultPropertiesUnionAsPrestoLinkedServiceResponse(
        PrestoLinkedServiceResponse.fromMap(map),
      ),
    'QuickBooks' =>
      GetLinkedServiceResultPropertiesUnionAsQuickBooksLinkedServiceResponse(
        QuickBooksLinkedServiceResponse.fromMap(map),
      ),
    'Quickbase' =>
      GetLinkedServiceResultPropertiesUnionAsQuickbaseLinkedServiceResponse(
        QuickbaseLinkedServiceResponse.fromMap(map),
      ),
    'Responsys' =>
      GetLinkedServiceResultPropertiesUnionAsResponsysLinkedServiceResponse(
        ResponsysLinkedServiceResponse.fromMap(map),
      ),
    'RestService' =>
      GetLinkedServiceResultPropertiesUnionAsRestServiceLinkedServiceResponse(
        RestServiceLinkedServiceResponse.fromMap(map),
      ),
    'Salesforce' =>
      GetLinkedServiceResultPropertiesUnionAsSalesforceLinkedServiceResponse(
        SalesforceLinkedServiceResponse.fromMap(map),
      ),
    'SalesforceMarketingCloud' =>
      GetLinkedServiceResultPropertiesUnionAsSalesforceMarketingCloudLinkedServiceResponse(
        SalesforceMarketingCloudLinkedServiceResponse.fromMap(map),
      ),
    'SalesforceServiceCloud' =>
      GetLinkedServiceResultPropertiesUnionAsSalesforceServiceCloudLinkedServiceResponse(
        SalesforceServiceCloudLinkedServiceResponse.fromMap(map),
      ),
    'SalesforceServiceCloudV2' =>
      GetLinkedServiceResultPropertiesUnionAsSalesforceServiceCloudV2LinkedServiceResponse(
        SalesforceServiceCloudV2LinkedServiceResponse.fromMap(map),
      ),
    'SalesforceV2' =>
      GetLinkedServiceResultPropertiesUnionAsSalesforceV2LinkedServiceResponse(
        SalesforceV2LinkedServiceResponse.fromMap(map),
      ),
    'SapBW' =>
      GetLinkedServiceResultPropertiesUnionAsSapBWLinkedServiceResponse(
        SapBWLinkedServiceResponse.fromMap(map),
      ),
    'SapCloudForCustomer' =>
      GetLinkedServiceResultPropertiesUnionAsSapCloudForCustomerLinkedServiceResponse(
        SapCloudForCustomerLinkedServiceResponse.fromMap(map),
      ),
    'SapEcc' =>
      GetLinkedServiceResultPropertiesUnionAsSapEccLinkedServiceResponse(
        SapEccLinkedServiceResponse.fromMap(map),
      ),
    'SapHana' =>
      GetLinkedServiceResultPropertiesUnionAsSapHanaLinkedServiceResponse(
        SapHanaLinkedServiceResponse.fromMap(map),
      ),
    'SapOdp' =>
      GetLinkedServiceResultPropertiesUnionAsSapOdpLinkedServiceResponse(
        SapOdpLinkedServiceResponse.fromMap(map),
      ),
    'SapOpenHub' =>
      GetLinkedServiceResultPropertiesUnionAsSapOpenHubLinkedServiceResponse(
        SapOpenHubLinkedServiceResponse.fromMap(map),
      ),
    'SapTable' =>
      GetLinkedServiceResultPropertiesUnionAsSapTableLinkedServiceResponse(
        SapTableLinkedServiceResponse.fromMap(map),
      ),
    'ServiceNow' =>
      GetLinkedServiceResultPropertiesUnionAsServiceNowLinkedServiceResponse(
        ServiceNowLinkedServiceResponse.fromMap(map),
      ),
    'ServiceNowV2' =>
      GetLinkedServiceResultPropertiesUnionAsServiceNowV2LinkedServiceResponse(
        ServiceNowV2LinkedServiceResponse.fromMap(map),
      ),
    'Sftp' =>
      GetLinkedServiceResultPropertiesUnionAsSftpServerLinkedServiceResponse(
        SftpServerLinkedServiceResponse.fromMap(map),
      ),
    'SharePointOnlineList' =>
      GetLinkedServiceResultPropertiesUnionAsSharePointOnlineListLinkedServiceResponse(
        SharePointOnlineListLinkedServiceResponse.fromMap(map),
      ),
    'Shopify' =>
      GetLinkedServiceResultPropertiesUnionAsShopifyLinkedServiceResponse(
        ShopifyLinkedServiceResponse.fromMap(map),
      ),
    'Smartsheet' =>
      GetLinkedServiceResultPropertiesUnionAsSmartsheetLinkedServiceResponse(
        SmartsheetLinkedServiceResponse.fromMap(map),
      ),
    'Snowflake' =>
      GetLinkedServiceResultPropertiesUnionAsSnowflakeLinkedServiceResponse(
        SnowflakeLinkedServiceResponse.fromMap(map),
      ),
    'SnowflakeV2' =>
      GetLinkedServiceResultPropertiesUnionAsSnowflakeV2LinkedServiceResponse(
        SnowflakeV2LinkedServiceResponse.fromMap(map),
      ),
    'Spark' =>
      GetLinkedServiceResultPropertiesUnionAsSparkLinkedServiceResponse(
        SparkLinkedServiceResponse.fromMap(map),
      ),
    'SqlServer' =>
      GetLinkedServiceResultPropertiesUnionAsSqlServerLinkedServiceResponse(
        SqlServerLinkedServiceResponse.fromMap(map),
      ),
    'Square' =>
      GetLinkedServiceResultPropertiesUnionAsSquareLinkedServiceResponse(
        SquareLinkedServiceResponse.fromMap(map),
      ),
    'Sybase' =>
      GetLinkedServiceResultPropertiesUnionAsSybaseLinkedServiceResponse(
        SybaseLinkedServiceResponse.fromMap(map),
      ),
    'TeamDesk' =>
      GetLinkedServiceResultPropertiesUnionAsTeamDeskLinkedServiceResponse(
        TeamDeskLinkedServiceResponse.fromMap(map),
      ),
    'Teradata' =>
      GetLinkedServiceResultPropertiesUnionAsTeradataLinkedServiceResponse(
        TeradataLinkedServiceResponse.fromMap(map),
      ),
    'Twilio' =>
      GetLinkedServiceResultPropertiesUnionAsTwilioLinkedServiceResponse(
        TwilioLinkedServiceResponse.fromMap(map),
      ),
    'Vertica' =>
      GetLinkedServiceResultPropertiesUnionAsVerticaLinkedServiceResponse(
        VerticaLinkedServiceResponse.fromMap(map),
      ),
    'Warehouse' =>
      GetLinkedServiceResultPropertiesUnionAsWarehouseLinkedServiceResponse(
        WarehouseLinkedServiceResponse.fromMap(map),
      ),
    'Web' => GetLinkedServiceResultPropertiesUnionAsWebLinkedServiceResponse(
      WebLinkedServiceResponse.fromMap(map),
    ),
    'Xero' => GetLinkedServiceResultPropertiesUnionAsXeroLinkedServiceResponse(
      XeroLinkedServiceResponse.fromMap(map),
    ),
    'Zendesk' =>
      GetLinkedServiceResultPropertiesUnionAsZendeskLinkedServiceResponse(
        ZendeskLinkedServiceResponse.fromMap(map),
      ),
    'Zoho' => GetLinkedServiceResultPropertiesUnionAsZohoLinkedServiceResponse(
      ZohoLinkedServiceResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown GetLinkedServiceResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetLinkedServiceResultPropertiesUnionAsAmazonMWSLinkedServiceResponse(
  final AmazonMWSLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AmazonMWS', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsAmazonRdsForOracleLinkedServiceResponse(
  final AmazonRdsForOracleLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonRdsForOracle',
    ...value.toMap(),
  };
}

final class const GetLinkedServiceResultPropertiesUnionAsAmazonRdsForSqlServerLinkedServiceResponse(
  final AmazonRdsForSqlServerLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonRdsForSqlServer',
    ...value.toMap(),
  };
}

final class const GetLinkedServiceResultPropertiesUnionAsAmazonRedshiftLinkedServiceResponse(
  final AmazonRedshiftLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AmazonRedshift', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsAmazonS3LinkedServiceResponse(
  final AmazonS3LinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AmazonS3', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsAmazonS3CompatibleLinkedServiceResponse(
  final AmazonS3CompatibleLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonS3Compatible',
    ...value.toMap(),
  };
}

final class const GetLinkedServiceResultPropertiesUnionAsAppFiguresLinkedServiceResponse(
  final AppFiguresLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AppFigures', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsAsanaLinkedServiceResponse(
  final AsanaLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Asana', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsAzureBatchLinkedServiceResponse(
  final AzureBatchLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureBatch', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsAzureBlobFSLinkedServiceResponse(
  final AzureBlobFSLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureBlobFS', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsAzureBlobStorageLinkedServiceResponse(
  final AzureBlobStorageLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobStorage',
    ...value.toMap(),
  };
}

final class const GetLinkedServiceResultPropertiesUnionAsAzureDataExplorerLinkedServiceResponse(
  final AzureDataExplorerLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataExplorer',
    ...value.toMap(),
  };
}

final class const GetLinkedServiceResultPropertiesUnionAsAzureDataLakeAnalyticsLinkedServiceResponse(
  final AzureDataLakeAnalyticsLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataLakeAnalytics',
    ...value.toMap(),
  };
}

final class const GetLinkedServiceResultPropertiesUnionAsAzureDataLakeStoreLinkedServiceResponse(
  final AzureDataLakeStoreLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataLakeStore',
    ...value.toMap(),
  };
}

final class const GetLinkedServiceResultPropertiesUnionAsAzureDatabricksLinkedServiceResponse(
  final AzureDatabricksLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureDatabricks', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsAzureDatabricksDeltaLakeLinkedServiceResponse(
  final AzureDatabricksDeltaLakeLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDatabricksDeltaLake',
    ...value.toMap(),
  };
}

final class const GetLinkedServiceResultPropertiesUnionAsAzureFileStorageLinkedServiceResponse(
  final AzureFileStorageLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFileStorage',
    ...value.toMap(),
  };
}

final class const GetLinkedServiceResultPropertiesUnionAsAzureFunctionLinkedServiceResponse(
  final AzureFunctionLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureFunction', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsAzureKeyVaultLinkedServiceResponse(
  final AzureKeyVaultLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureKeyVault', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsAzureMLLinkedServiceResponse(
  final AzureMLLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureML', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsAzureMLServiceLinkedServiceResponse(
  final AzureMLServiceLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureMLService', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsAzureMariaDBLinkedServiceResponse(
  final AzureMariaDBLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureMariaDB', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsAzureMySqlLinkedServiceResponse(
  final AzureMySqlLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureMySql', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsAzurePostgreSqlLinkedServiceResponse(
  final AzurePostgreSqlLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzurePostgreSql', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsAzureSearchLinkedServiceResponse(
  final AzureSearchLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureSearch', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsAzureSqlDWLinkedServiceResponse(
  final AzureSqlDWLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureSqlDW', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsAzureSqlDatabaseLinkedServiceResponse(
  final AzureSqlDatabaseLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureSqlDatabase',
    ...value.toMap(),
  };
}

final class const GetLinkedServiceResultPropertiesUnionAsAzureSqlMILinkedServiceResponse(
  final AzureSqlMILinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureSqlMI', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsAzureStorageLinkedServiceResponse(
  final AzureStorageLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureStorage', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsAzureSynapseArtifactsLinkedServiceResponse(
  final AzureSynapseArtifactsLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureSynapseArtifacts',
    ...value.toMap(),
  };
}

final class const GetLinkedServiceResultPropertiesUnionAsAzureTableStorageLinkedServiceResponse(
  final AzureTableStorageLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureTableStorage',
    ...value.toMap(),
  };
}

final class const GetLinkedServiceResultPropertiesUnionAsCassandraLinkedServiceResponse(
  final CassandraLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Cassandra', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsCommonDataServiceForAppsLinkedServiceResponse(
  final CommonDataServiceForAppsLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'CommonDataServiceForApps',
    ...value.toMap(),
  };
}

final class const GetLinkedServiceResultPropertiesUnionAsConcurLinkedServiceResponse(
  final ConcurLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Concur', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsCosmosDbLinkedServiceResponse(
  final CosmosDbLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'CosmosDb', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsCosmosDbMongoDbApiLinkedServiceResponse(
  final CosmosDbMongoDbApiLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'CosmosDbMongoDbApi',
    ...value.toMap(),
  };
}

final class const GetLinkedServiceResultPropertiesUnionAsCouchbaseLinkedServiceResponse(
  final CouchbaseLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Couchbase', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsCustomDataSourceLinkedServiceResponse(
  final CustomDataSourceLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'CustomDataSource',
    ...value.toMap(),
  };
}

final class const GetLinkedServiceResultPropertiesUnionAsDataworldLinkedServiceResponse(
  final DataworldLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Dataworld', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsDb2LinkedServiceResponse(
  final Db2LinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Db2', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsDrillLinkedServiceResponse(
  final DrillLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Drill', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsDynamicsLinkedServiceResponse(
  final DynamicsLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Dynamics', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsDynamicsAXLinkedServiceResponse(
  final DynamicsAXLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'DynamicsAX', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsDynamicsCrmLinkedServiceResponse(
  final DynamicsCrmLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'DynamicsCrm', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsEloquaLinkedServiceResponse(
  final EloquaLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Eloqua', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsFileServerLinkedServiceResponse(
  final FileServerLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'FileServer', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsFtpServerLinkedServiceResponse(
  final FtpServerLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'FtpServer', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsGoogleAdWordsLinkedServiceResponse(
  final GoogleAdWordsLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'GoogleAdWords', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsGoogleBigQueryLinkedServiceResponse(
  final GoogleBigQueryLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'GoogleBigQuery', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsGoogleBigQueryV2LinkedServiceResponse(
  final GoogleBigQueryV2LinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GoogleBigQueryV2',
    ...value.toMap(),
  };
}

final class const GetLinkedServiceResultPropertiesUnionAsGoogleCloudStorageLinkedServiceResponse(
  final GoogleCloudStorageLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GoogleCloudStorage',
    ...value.toMap(),
  };
}

final class const GetLinkedServiceResultPropertiesUnionAsGoogleSheetsLinkedServiceResponse(
  final GoogleSheetsLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'GoogleSheets', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsGreenplumLinkedServiceResponse(
  final GreenplumLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Greenplum', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsHBaseLinkedServiceResponse(
  final HBaseLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HBase', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsHDInsightLinkedServiceResponse(
  final HDInsightLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HDInsight', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsHDInsightOnDemandLinkedServiceResponse(
  final HDInsightOnDemandLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HDInsightOnDemand',
    ...value.toMap(),
  };
}

final class const GetLinkedServiceResultPropertiesUnionAsHdfsLinkedServiceResponse(
  final HdfsLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Hdfs', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsHiveLinkedServiceResponse(
  final HiveLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Hive', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsHttpLinkedServiceResponse(
  final HttpLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HttpServer', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsHubspotLinkedServiceResponse(
  final HubspotLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Hubspot', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsImpalaLinkedServiceResponse(
  final ImpalaLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Impala', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsInformixLinkedServiceResponse(
  final InformixLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Informix', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsJiraLinkedServiceResponse(
  final JiraLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Jira', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsLakeHouseLinkedServiceResponse(
  final LakeHouseLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Lakehouse', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsMagentoLinkedServiceResponse(
  final MagentoLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Magento', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsMariaDBLinkedServiceResponse(
  final MariaDBLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MariaDB', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsMarketoLinkedServiceResponse(
  final MarketoLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Marketo', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsMicrosoftAccessLinkedServiceResponse(
  final MicrosoftAccessLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MicrosoftAccess', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsMongoDbLinkedServiceResponse(
  final MongoDbLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MongoDb', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsMongoDbAtlasLinkedServiceResponse(
  final MongoDbAtlasLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MongoDbAtlas', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsMongoDbV2LinkedServiceResponse(
  final MongoDbV2LinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MongoDbV2', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsMySqlLinkedServiceResponse(
  final MySqlLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MySql', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsNetezzaLinkedServiceResponse(
  final NetezzaLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Netezza', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsODataLinkedServiceResponse(
  final ODataLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'OData', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsOdbcLinkedServiceResponse(
  final OdbcLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Odbc', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsOffice365LinkedServiceResponse(
  final Office365LinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Office365', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsOracleLinkedServiceResponse(
  final OracleLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Oracle', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsOracleCloudStorageLinkedServiceResponse(
  final OracleCloudStorageLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'OracleCloudStorage',
    ...value.toMap(),
  };
}

final class const GetLinkedServiceResultPropertiesUnionAsOracleServiceCloudLinkedServiceResponse(
  final OracleServiceCloudLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'OracleServiceCloud',
    ...value.toMap(),
  };
}

final class const GetLinkedServiceResultPropertiesUnionAsPaypalLinkedServiceResponse(
  final PaypalLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Paypal', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsPhoenixLinkedServiceResponse(
  final PhoenixLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Phoenix', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsPostgreSqlLinkedServiceResponse(
  final PostgreSqlLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'PostgreSql', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsPostgreSqlV2LinkedServiceResponse(
  final PostgreSqlV2LinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'PostgreSqlV2', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsPrestoLinkedServiceResponse(
  final PrestoLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Presto', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsQuickBooksLinkedServiceResponse(
  final QuickBooksLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'QuickBooks', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsQuickbaseLinkedServiceResponse(
  final QuickbaseLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Quickbase', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsResponsysLinkedServiceResponse(
  final ResponsysLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Responsys', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsRestServiceLinkedServiceResponse(
  final RestServiceLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'RestService', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsSalesforceLinkedServiceResponse(
  final SalesforceLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Salesforce', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsSalesforceMarketingCloudLinkedServiceResponse(
  final SalesforceMarketingCloudLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SalesforceMarketingCloud',
    ...value.toMap(),
  };
}

final class const GetLinkedServiceResultPropertiesUnionAsSalesforceServiceCloudLinkedServiceResponse(
  final SalesforceServiceCloudLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SalesforceServiceCloud',
    ...value.toMap(),
  };
}

final class const GetLinkedServiceResultPropertiesUnionAsSalesforceServiceCloudV2LinkedServiceResponse(
  final SalesforceServiceCloudV2LinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SalesforceServiceCloudV2',
    ...value.toMap(),
  };
}

final class const GetLinkedServiceResultPropertiesUnionAsSalesforceV2LinkedServiceResponse(
  final SalesforceV2LinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SalesforceV2', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsSapBWLinkedServiceResponse(
  final SapBWLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SapBW', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsSapCloudForCustomerLinkedServiceResponse(
  final SapCloudForCustomerLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SapCloudForCustomer',
    ...value.toMap(),
  };
}

final class const GetLinkedServiceResultPropertiesUnionAsSapEccLinkedServiceResponse(
  final SapEccLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SapEcc', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsSapHanaLinkedServiceResponse(
  final SapHanaLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SapHana', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsSapOdpLinkedServiceResponse(
  final SapOdpLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SapOdp', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsSapOpenHubLinkedServiceResponse(
  final SapOpenHubLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SapOpenHub', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsSapTableLinkedServiceResponse(
  final SapTableLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SapTable', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsServiceNowLinkedServiceResponse(
  final ServiceNowLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ServiceNow', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsServiceNowV2LinkedServiceResponse(
  final ServiceNowV2LinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ServiceNowV2', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsSftpServerLinkedServiceResponse(
  final SftpServerLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Sftp', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsSharePointOnlineListLinkedServiceResponse(
  final SharePointOnlineListLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SharePointOnlineList',
    ...value.toMap(),
  };
}

final class const GetLinkedServiceResultPropertiesUnionAsShopifyLinkedServiceResponse(
  final ShopifyLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Shopify', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsSmartsheetLinkedServiceResponse(
  final SmartsheetLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Smartsheet', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsSnowflakeLinkedServiceResponse(
  final SnowflakeLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Snowflake', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsSnowflakeV2LinkedServiceResponse(
  final SnowflakeV2LinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SnowflakeV2', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsSparkLinkedServiceResponse(
  final SparkLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Spark', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsSqlServerLinkedServiceResponse(
  final SqlServerLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SqlServer', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsSquareLinkedServiceResponse(
  final SquareLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Square', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsSybaseLinkedServiceResponse(
  final SybaseLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Sybase', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsTeamDeskLinkedServiceResponse(
  final TeamDeskLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'TeamDesk', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsTeradataLinkedServiceResponse(
  final TeradataLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Teradata', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsTwilioLinkedServiceResponse(
  final TwilioLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Twilio', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsVerticaLinkedServiceResponse(
  final VerticaLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Vertica', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsWarehouseLinkedServiceResponse(
  final WarehouseLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Warehouse', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsWebLinkedServiceResponse(
  final WebLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Web', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsXeroLinkedServiceResponse(
  final XeroLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Xero', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsZendeskLinkedServiceResponse(
  final ZendeskLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Zendesk', ...value.toMap()};
}

final class const GetLinkedServiceResultPropertiesUnionAsZohoLinkedServiceResponse(
  final ZohoLinkedServiceResponse value,
) extends GetLinkedServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Zoho', ...value.toMap()};
}
