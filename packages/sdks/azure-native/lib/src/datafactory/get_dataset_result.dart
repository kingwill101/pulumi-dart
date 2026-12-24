import 'package:pulumi/pulumi.dart' as pulumi;

import 'amazon_mwsobject_dataset_response.dart';
import 'amazon_rds_for_oracle_table_dataset_response.dart';
import 'amazon_rds_for_sql_server_table_dataset_response.dart';
import 'amazon_redshift_table_dataset_response.dart';
import 'amazon_s3_dataset_response.dart';
import 'avro_dataset_response.dart';
import 'azure_blob_dataset_response.dart';
import 'azure_blob_fsdataset_response.dart';
import 'azure_data_explorer_table_dataset_response.dart';
import 'azure_data_lake_store_dataset_response.dart';
import 'azure_databricks_delta_lake_dataset_response.dart';
import 'azure_maria_dbtable_dataset_response.dart';
import 'azure_my_sql_table_dataset_response.dart';
import 'azure_postgre_sql_table_dataset_response.dart';
import 'azure_search_index_dataset_response.dart';
import 'azure_sql_dwtable_dataset_response.dart';
import 'azure_sql_mitable_dataset_response.dart';
import 'azure_sql_table_dataset_response.dart';
import 'azure_table_dataset_response.dart';
import 'binary_dataset_response.dart';
import 'cassandra_table_dataset_response.dart';
import 'common_data_service_for_apps_entity_dataset_response.dart';
import 'concur_object_dataset_response.dart';
import 'cosmos_db_mongo_db_api_collection_dataset_response.dart';
import 'cosmos_db_sql_api_collection_dataset_response.dart';
import 'couchbase_table_dataset_response.dart';
import 'custom_dataset_response.dart';
import 'db2_table_dataset_response.dart';
import 'delimited_text_dataset_response.dart';
import 'document_db_collection_dataset_response.dart';
import 'drill_table_dataset_response.dart';
import 'dynamics_axresource_dataset_response.dart';
import 'dynamics_crm_entity_dataset_response.dart';
import 'dynamics_entity_dataset_response.dart';
import 'eloqua_object_dataset_response.dart';
import 'excel_dataset_response.dart';
import 'file_share_dataset_response.dart';
import 'google_ad_words_object_dataset_response.dart';
import 'google_big_query_object_dataset_response.dart';
import 'google_big_query_v2_object_dataset_response.dart';
import 'greenplum_table_dataset_response.dart';
import 'hbase_object_dataset_response.dart';
import 'hive_object_dataset_response.dart';
import 'http_dataset_response.dart';
import 'hubspot_object_dataset_response.dart';
import 'iceberg_dataset_response.dart';
import 'impala_object_dataset_response.dart';
import 'informix_table_dataset_response.dart';
import 'jira_object_dataset_response.dart';
import 'json_dataset_response.dart';
import 'lake_house_table_dataset_response.dart';
import 'magento_object_dataset_response.dart';
import 'maria_dbtable_dataset_response.dart';
import 'marketo_object_dataset_response.dart';
import 'microsoft_access_table_dataset_response.dart';
import 'mongo_db_atlas_collection_dataset_response.dart';
import 'mongo_db_collection_dataset_response.dart';
import 'mongo_db_v2_collection_dataset_response.dart';
import 'my_sql_table_dataset_response.dart';
import 'netezza_table_dataset_response.dart';
import 'odata_resource_dataset_response.dart';
import 'odbc_table_dataset_response.dart';
import 'office365_dataset_response.dart';
import 'oracle_service_cloud_object_dataset_response.dart';
import 'oracle_table_dataset_response.dart';
import 'orc_dataset_response.dart';
import 'parquet_dataset_response.dart';
import 'paypal_object_dataset_response.dart';
import 'phoenix_object_dataset_response.dart';
import 'postgre_sql_table_dataset_response.dart';
import 'postgre_sql_v2_table_dataset_response.dart';
import 'presto_object_dataset_response.dart';
import 'quick_books_object_dataset_response.dart';
import 'relational_table_dataset_response.dart';
import 'responsys_object_dataset_response.dart';
import 'rest_resource_dataset_response.dart';
import 'salesforce_marketing_cloud_object_dataset_response.dart';
import 'salesforce_object_dataset_response.dart';
import 'salesforce_service_cloud_object_dataset_response.dart';
import 'salesforce_service_cloud_v2_object_dataset_response.dart';
import 'salesforce_v2_object_dataset_response.dart';
import 'sap_bw_cube_dataset_response.dart';
import 'sap_cloud_for_customer_resource_dataset_response.dart';
import 'sap_ecc_resource_dataset_response.dart';
import 'sap_hana_table_dataset_response.dart';
import 'sap_odp_resource_dataset_response.dart';
import 'sap_open_hub_table_dataset_response.dart';
import 'sap_table_resource_dataset_response.dart';
import 'service_now_object_dataset_response.dart';
import 'service_now_v2_object_dataset_response.dart';
import 'share_point_online_list_resource_dataset_response.dart';
import 'shopify_object_dataset_response.dart';
import 'snowflake_dataset_response.dart';
import 'snowflake_v2_dataset_response.dart';
import 'spark_object_dataset_response.dart';
import 'sql_server_table_dataset_response.dart';
import 'square_object_dataset_response.dart';
import 'sybase_table_dataset_response.dart';
import 'system_data_response.dart';
import 'teradata_table_dataset_response.dart';
import 'vertica_table_dataset_response.dart';
import 'warehouse_table_dataset_response.dart';
import 'web_table_dataset_response.dart';
import 'xero_object_dataset_response.dart';
import 'xml_dataset_response.dart';
import 'zoho_object_dataset_response.dart';

/// Result data returned by getDataset.
class const GetDatasetResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// "If etag is provided in the response body, it may also be provided as a header per the normal etag convention.  Entity tags are used for comparing two or more entities from the same requested resource. HTTP/1.1 uses entity tags in the etag (section 14.19), If-Match (section 14.24), If-None-Match (section 14.26), and If-Range (section 14.27) header fields.")
  final String? etag,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// Dataset properties.
  final dynamic properties,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  /// Typed view of [properties].
  GetDatasetResultPropertiesUnion? get propertiesValue => pulumi.decodeOptional(
    properties,
    GetDatasetResultPropertiesUnion.fromValue,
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
sealed class GetDatasetResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetDatasetResultPropertiesUnion item => item,
    AmazonMWSObjectDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsAmazonMWSObjectDatasetResponse(item),
    AmazonRdsForOracleTableDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsAmazonRdsForOracleTableDatasetResponse(
        item,
      ),
    AmazonRdsForSqlServerTableDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsAmazonRdsForSqlServerTableDatasetResponse(
        item,
      ),
    AmazonRedshiftTableDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsAmazonRedshiftTableDatasetResponse(item),
    AmazonS3DatasetResponse item =>
      GetDatasetResultPropertiesUnionAsAmazonS3DatasetResponse(item),
    AvroDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsAvroDatasetResponse(item),
    AzureBlobDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsAzureBlobDatasetResponse(item),
    AzureBlobFSDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsAzureBlobFSDatasetResponse(item),
    AzureDataExplorerTableDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsAzureDataExplorerTableDatasetResponse(
        item,
      ),
    AzureDataLakeStoreDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsAzureDataLakeStoreDatasetResponse(item),
    AzureDatabricksDeltaLakeDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsAzureDatabricksDeltaLakeDatasetResponse(
        item,
      ),
    AzureMariaDBTableDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsAzureMariaDBTableDatasetResponse(item),
    AzureMySqlTableDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsAzureMySqlTableDatasetResponse(item),
    AzurePostgreSqlTableDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsAzurePostgreSqlTableDatasetResponse(
        item,
      ),
    AzureSearchIndexDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsAzureSearchIndexDatasetResponse(item),
    AzureSqlDWTableDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsAzureSqlDWTableDatasetResponse(item),
    AzureSqlMITableDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsAzureSqlMITableDatasetResponse(item),
    AzureSqlTableDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsAzureSqlTableDatasetResponse(item),
    AzureTableDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsAzureTableDatasetResponse(item),
    BinaryDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsBinaryDatasetResponse(item),
    CassandraTableDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsCassandraTableDatasetResponse(item),
    CommonDataServiceForAppsEntityDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsCommonDataServiceForAppsEntityDatasetResponse(
        item,
      ),
    ConcurObjectDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsConcurObjectDatasetResponse(item),
    CosmosDbMongoDbApiCollectionDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsCosmosDbMongoDbApiCollectionDatasetResponse(
        item,
      ),
    CosmosDbSqlApiCollectionDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsCosmosDbSqlApiCollectionDatasetResponse(
        item,
      ),
    CouchbaseTableDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsCouchbaseTableDatasetResponse(item),
    CustomDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsCustomDatasetResponse(item),
    Db2TableDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsDb2TableDatasetResponse(item),
    DelimitedTextDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsDelimitedTextDatasetResponse(item),
    DocumentDbCollectionDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsDocumentDbCollectionDatasetResponse(
        item,
      ),
    DrillTableDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsDrillTableDatasetResponse(item),
    DynamicsAXResourceDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsDynamicsAXResourceDatasetResponse(item),
    DynamicsCrmEntityDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsDynamicsCrmEntityDatasetResponse(item),
    DynamicsEntityDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsDynamicsEntityDatasetResponse(item),
    EloquaObjectDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsEloquaObjectDatasetResponse(item),
    ExcelDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsExcelDatasetResponse(item),
    FileShareDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsFileShareDatasetResponse(item),
    GoogleAdWordsObjectDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsGoogleAdWordsObjectDatasetResponse(item),
    GoogleBigQueryObjectDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsGoogleBigQueryObjectDatasetResponse(
        item,
      ),
    GoogleBigQueryV2ObjectDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsGoogleBigQueryV2ObjectDatasetResponse(
        item,
      ),
    GreenplumTableDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsGreenplumTableDatasetResponse(item),
    HBaseObjectDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsHBaseObjectDatasetResponse(item),
    HiveObjectDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsHiveObjectDatasetResponse(item),
    HttpDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsHttpDatasetResponse(item),
    HubspotObjectDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsHubspotObjectDatasetResponse(item),
    IcebergDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsIcebergDatasetResponse(item),
    ImpalaObjectDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsImpalaObjectDatasetResponse(item),
    InformixTableDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsInformixTableDatasetResponse(item),
    JiraObjectDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsJiraObjectDatasetResponse(item),
    JsonDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsJsonDatasetResponse(item),
    LakeHouseTableDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsLakeHouseTableDatasetResponse(item),
    MagentoObjectDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsMagentoObjectDatasetResponse(item),
    MariaDBTableDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsMariaDBTableDatasetResponse(item),
    MarketoObjectDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsMarketoObjectDatasetResponse(item),
    MicrosoftAccessTableDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsMicrosoftAccessTableDatasetResponse(
        item,
      ),
    MongoDbAtlasCollectionDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsMongoDbAtlasCollectionDatasetResponse(
        item,
      ),
    MongoDbCollectionDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsMongoDbCollectionDatasetResponse(item),
    MongoDbV2CollectionDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsMongoDbV2CollectionDatasetResponse(item),
    MySqlTableDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsMySqlTableDatasetResponse(item),
    NetezzaTableDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsNetezzaTableDatasetResponse(item),
    ODataResourceDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsODataResourceDatasetResponse(item),
    OdbcTableDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsOdbcTableDatasetResponse(item),
    Office365DatasetResponse item =>
      GetDatasetResultPropertiesUnionAsOffice365DatasetResponse(item),
    OracleServiceCloudObjectDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsOracleServiceCloudObjectDatasetResponse(
        item,
      ),
    OracleTableDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsOracleTableDatasetResponse(item),
    OrcDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsOrcDatasetResponse(item),
    ParquetDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsParquetDatasetResponse(item),
    PaypalObjectDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsPaypalObjectDatasetResponse(item),
    PhoenixObjectDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsPhoenixObjectDatasetResponse(item),
    PostgreSqlTableDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsPostgreSqlTableDatasetResponse(item),
    PostgreSqlV2TableDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsPostgreSqlV2TableDatasetResponse(item),
    PrestoObjectDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsPrestoObjectDatasetResponse(item),
    QuickBooksObjectDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsQuickBooksObjectDatasetResponse(item),
    RelationalTableDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsRelationalTableDatasetResponse(item),
    ResponsysObjectDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsResponsysObjectDatasetResponse(item),
    RestResourceDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsRestResourceDatasetResponse(item),
    SalesforceMarketingCloudObjectDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsSalesforceMarketingCloudObjectDatasetResponse(
        item,
      ),
    SalesforceObjectDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsSalesforceObjectDatasetResponse(item),
    SalesforceServiceCloudObjectDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsSalesforceServiceCloudObjectDatasetResponse(
        item,
      ),
    SalesforceServiceCloudV2ObjectDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsSalesforceServiceCloudV2ObjectDatasetResponse(
        item,
      ),
    SalesforceV2ObjectDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsSalesforceV2ObjectDatasetResponse(item),
    SapBwCubeDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsSapBwCubeDatasetResponse(item),
    SapCloudForCustomerResourceDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsSapCloudForCustomerResourceDatasetResponse(
        item,
      ),
    SapEccResourceDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsSapEccResourceDatasetResponse(item),
    SapHanaTableDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsSapHanaTableDatasetResponse(item),
    SapOdpResourceDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsSapOdpResourceDatasetResponse(item),
    SapOpenHubTableDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsSapOpenHubTableDatasetResponse(item),
    SapTableResourceDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsSapTableResourceDatasetResponse(item),
    ServiceNowObjectDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsServiceNowObjectDatasetResponse(item),
    ServiceNowV2ObjectDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsServiceNowV2ObjectDatasetResponse(item),
    SharePointOnlineListResourceDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsSharePointOnlineListResourceDatasetResponse(
        item,
      ),
    ShopifyObjectDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsShopifyObjectDatasetResponse(item),
    SnowflakeDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsSnowflakeDatasetResponse(item),
    SnowflakeV2DatasetResponse item =>
      GetDatasetResultPropertiesUnionAsSnowflakeV2DatasetResponse(item),
    SparkObjectDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsSparkObjectDatasetResponse(item),
    SqlServerTableDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsSqlServerTableDatasetResponse(item),
    SquareObjectDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsSquareObjectDatasetResponse(item),
    SybaseTableDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsSybaseTableDatasetResponse(item),
    TeradataTableDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsTeradataTableDatasetResponse(item),
    VerticaTableDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsVerticaTableDatasetResponse(item),
    WarehouseTableDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsWarehouseTableDatasetResponse(item),
    WebTableDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsWebTableDatasetResponse(item),
    XeroObjectDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsXeroObjectDatasetResponse(item),
    XmlDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsXmlDatasetResponse(item),
    ZohoObjectDatasetResponse item =>
      GetDatasetResultPropertiesUnionAsZohoObjectDatasetResponse(item),
    Map map => pulumi.decodeObject(
      map,
      GetDatasetResultPropertiesUnion.fromMap,
    ),
    _ => throw FormatException('Invalid GetDatasetResultPropertiesUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AmazonMWSObject' =>
      GetDatasetResultPropertiesUnionAsAmazonMWSObjectDatasetResponse(
        AmazonMWSObjectDatasetResponse.fromMap(map),
      ),
    'AmazonRdsForOracleTable' =>
      GetDatasetResultPropertiesUnionAsAmazonRdsForOracleTableDatasetResponse(
        AmazonRdsForOracleTableDatasetResponse.fromMap(map),
      ),
    'AmazonRdsForSqlServerTable' =>
      GetDatasetResultPropertiesUnionAsAmazonRdsForSqlServerTableDatasetResponse(
        AmazonRdsForSqlServerTableDatasetResponse.fromMap(map),
      ),
    'AmazonRedshiftTable' =>
      GetDatasetResultPropertiesUnionAsAmazonRedshiftTableDatasetResponse(
        AmazonRedshiftTableDatasetResponse.fromMap(map),
      ),
    'AmazonS3Object' =>
      GetDatasetResultPropertiesUnionAsAmazonS3DatasetResponse(
        AmazonS3DatasetResponse.fromMap(map),
      ),
    'Avro' => GetDatasetResultPropertiesUnionAsAvroDatasetResponse(
      AvroDatasetResponse.fromMap(map),
    ),
    'AzureBlob' => GetDatasetResultPropertiesUnionAsAzureBlobDatasetResponse(
      AzureBlobDatasetResponse.fromMap(map),
    ),
    'AzureBlobFSFile' =>
      GetDatasetResultPropertiesUnionAsAzureBlobFSDatasetResponse(
        AzureBlobFSDatasetResponse.fromMap(map),
      ),
    'AzureDataExplorerTable' =>
      GetDatasetResultPropertiesUnionAsAzureDataExplorerTableDatasetResponse(
        AzureDataExplorerTableDatasetResponse.fromMap(map),
      ),
    'AzureDataLakeStoreFile' =>
      GetDatasetResultPropertiesUnionAsAzureDataLakeStoreDatasetResponse(
        AzureDataLakeStoreDatasetResponse.fromMap(map),
      ),
    'AzureDatabricksDeltaLakeDataset' =>
      GetDatasetResultPropertiesUnionAsAzureDatabricksDeltaLakeDatasetResponse(
        AzureDatabricksDeltaLakeDatasetResponse.fromMap(map),
      ),
    'AzureMariaDBTable' =>
      GetDatasetResultPropertiesUnionAsAzureMariaDBTableDatasetResponse(
        AzureMariaDBTableDatasetResponse.fromMap(map),
      ),
    'AzureMySqlTable' =>
      GetDatasetResultPropertiesUnionAsAzureMySqlTableDatasetResponse(
        AzureMySqlTableDatasetResponse.fromMap(map),
      ),
    'AzurePostgreSqlTable' =>
      GetDatasetResultPropertiesUnionAsAzurePostgreSqlTableDatasetResponse(
        AzurePostgreSqlTableDatasetResponse.fromMap(map),
      ),
    'AzureSearchIndex' =>
      GetDatasetResultPropertiesUnionAsAzureSearchIndexDatasetResponse(
        AzureSearchIndexDatasetResponse.fromMap(map),
      ),
    'AzureSqlDWTable' =>
      GetDatasetResultPropertiesUnionAsAzureSqlDWTableDatasetResponse(
        AzureSqlDWTableDatasetResponse.fromMap(map),
      ),
    'AzureSqlMITable' =>
      GetDatasetResultPropertiesUnionAsAzureSqlMITableDatasetResponse(
        AzureSqlMITableDatasetResponse.fromMap(map),
      ),
    'AzureSqlTable' =>
      GetDatasetResultPropertiesUnionAsAzureSqlTableDatasetResponse(
        AzureSqlTableDatasetResponse.fromMap(map),
      ),
    'AzureTable' => GetDatasetResultPropertiesUnionAsAzureTableDatasetResponse(
      AzureTableDatasetResponse.fromMap(map),
    ),
    'Binary' => GetDatasetResultPropertiesUnionAsBinaryDatasetResponse(
      BinaryDatasetResponse.fromMap(map),
    ),
    'CassandraTable' =>
      GetDatasetResultPropertiesUnionAsCassandraTableDatasetResponse(
        CassandraTableDatasetResponse.fromMap(map),
      ),
    'CommonDataServiceForAppsEntity' =>
      GetDatasetResultPropertiesUnionAsCommonDataServiceForAppsEntityDatasetResponse(
        CommonDataServiceForAppsEntityDatasetResponse.fromMap(map),
      ),
    'ConcurObject' =>
      GetDatasetResultPropertiesUnionAsConcurObjectDatasetResponse(
        ConcurObjectDatasetResponse.fromMap(map),
      ),
    'CosmosDbMongoDbApiCollection' =>
      GetDatasetResultPropertiesUnionAsCosmosDbMongoDbApiCollectionDatasetResponse(
        CosmosDbMongoDbApiCollectionDatasetResponse.fromMap(map),
      ),
    'CosmosDbSqlApiCollection' =>
      GetDatasetResultPropertiesUnionAsCosmosDbSqlApiCollectionDatasetResponse(
        CosmosDbSqlApiCollectionDatasetResponse.fromMap(map),
      ),
    'CouchbaseTable' =>
      GetDatasetResultPropertiesUnionAsCouchbaseTableDatasetResponse(
        CouchbaseTableDatasetResponse.fromMap(map),
      ),
    'CustomDataset' => GetDatasetResultPropertiesUnionAsCustomDatasetResponse(
      CustomDatasetResponse.fromMap(map),
    ),
    'Db2Table' => GetDatasetResultPropertiesUnionAsDb2TableDatasetResponse(
      Db2TableDatasetResponse.fromMap(map),
    ),
    'DelimitedText' =>
      GetDatasetResultPropertiesUnionAsDelimitedTextDatasetResponse(
        DelimitedTextDatasetResponse.fromMap(map),
      ),
    'DocumentDbCollection' =>
      GetDatasetResultPropertiesUnionAsDocumentDbCollectionDatasetResponse(
        DocumentDbCollectionDatasetResponse.fromMap(map),
      ),
    'DrillTable' => GetDatasetResultPropertiesUnionAsDrillTableDatasetResponse(
      DrillTableDatasetResponse.fromMap(map),
    ),
    'DynamicsAXResource' =>
      GetDatasetResultPropertiesUnionAsDynamicsAXResourceDatasetResponse(
        DynamicsAXResourceDatasetResponse.fromMap(map),
      ),
    'DynamicsCrmEntity' =>
      GetDatasetResultPropertiesUnionAsDynamicsCrmEntityDatasetResponse(
        DynamicsCrmEntityDatasetResponse.fromMap(map),
      ),
    'DynamicsEntity' =>
      GetDatasetResultPropertiesUnionAsDynamicsEntityDatasetResponse(
        DynamicsEntityDatasetResponse.fromMap(map),
      ),
    'EloquaObject' =>
      GetDatasetResultPropertiesUnionAsEloquaObjectDatasetResponse(
        EloquaObjectDatasetResponse.fromMap(map),
      ),
    'Excel' => GetDatasetResultPropertiesUnionAsExcelDatasetResponse(
      ExcelDatasetResponse.fromMap(map),
    ),
    'FileShare' => GetDatasetResultPropertiesUnionAsFileShareDatasetResponse(
      FileShareDatasetResponse.fromMap(map),
    ),
    'GoogleAdWordsObject' =>
      GetDatasetResultPropertiesUnionAsGoogleAdWordsObjectDatasetResponse(
        GoogleAdWordsObjectDatasetResponse.fromMap(map),
      ),
    'GoogleBigQueryObject' =>
      GetDatasetResultPropertiesUnionAsGoogleBigQueryObjectDatasetResponse(
        GoogleBigQueryObjectDatasetResponse.fromMap(map),
      ),
    'GoogleBigQueryV2Object' =>
      GetDatasetResultPropertiesUnionAsGoogleBigQueryV2ObjectDatasetResponse(
        GoogleBigQueryV2ObjectDatasetResponse.fromMap(map),
      ),
    'GreenplumTable' =>
      GetDatasetResultPropertiesUnionAsGreenplumTableDatasetResponse(
        GreenplumTableDatasetResponse.fromMap(map),
      ),
    'HBaseObject' =>
      GetDatasetResultPropertiesUnionAsHBaseObjectDatasetResponse(
        HBaseObjectDatasetResponse.fromMap(map),
      ),
    'HiveObject' => GetDatasetResultPropertiesUnionAsHiveObjectDatasetResponse(
      HiveObjectDatasetResponse.fromMap(map),
    ),
    'HttpFile' => GetDatasetResultPropertiesUnionAsHttpDatasetResponse(
      HttpDatasetResponse.fromMap(map),
    ),
    'HubspotObject' =>
      GetDatasetResultPropertiesUnionAsHubspotObjectDatasetResponse(
        HubspotObjectDatasetResponse.fromMap(map),
      ),
    'Iceberg' => GetDatasetResultPropertiesUnionAsIcebergDatasetResponse(
      IcebergDatasetResponse.fromMap(map),
    ),
    'ImpalaObject' =>
      GetDatasetResultPropertiesUnionAsImpalaObjectDatasetResponse(
        ImpalaObjectDatasetResponse.fromMap(map),
      ),
    'InformixTable' =>
      GetDatasetResultPropertiesUnionAsInformixTableDatasetResponse(
        InformixTableDatasetResponse.fromMap(map),
      ),
    'JiraObject' => GetDatasetResultPropertiesUnionAsJiraObjectDatasetResponse(
      JiraObjectDatasetResponse.fromMap(map),
    ),
    'Json' => GetDatasetResultPropertiesUnionAsJsonDatasetResponse(
      JsonDatasetResponse.fromMap(map),
    ),
    'LakehouseTable' =>
      GetDatasetResultPropertiesUnionAsLakeHouseTableDatasetResponse(
        LakeHouseTableDatasetResponse.fromMap(map),
      ),
    'MagentoObject' =>
      GetDatasetResultPropertiesUnionAsMagentoObjectDatasetResponse(
        MagentoObjectDatasetResponse.fromMap(map),
      ),
    'MariaDBTable' =>
      GetDatasetResultPropertiesUnionAsMariaDBTableDatasetResponse(
        MariaDBTableDatasetResponse.fromMap(map),
      ),
    'MarketoObject' =>
      GetDatasetResultPropertiesUnionAsMarketoObjectDatasetResponse(
        MarketoObjectDatasetResponse.fromMap(map),
      ),
    'MicrosoftAccessTable' =>
      GetDatasetResultPropertiesUnionAsMicrosoftAccessTableDatasetResponse(
        MicrosoftAccessTableDatasetResponse.fromMap(map),
      ),
    'MongoDbAtlasCollection' =>
      GetDatasetResultPropertiesUnionAsMongoDbAtlasCollectionDatasetResponse(
        MongoDbAtlasCollectionDatasetResponse.fromMap(map),
      ),
    'MongoDbCollection' =>
      GetDatasetResultPropertiesUnionAsMongoDbCollectionDatasetResponse(
        MongoDbCollectionDatasetResponse.fromMap(map),
      ),
    'MongoDbV2Collection' =>
      GetDatasetResultPropertiesUnionAsMongoDbV2CollectionDatasetResponse(
        MongoDbV2CollectionDatasetResponse.fromMap(map),
      ),
    'MySqlTable' => GetDatasetResultPropertiesUnionAsMySqlTableDatasetResponse(
      MySqlTableDatasetResponse.fromMap(map),
    ),
    'NetezzaTable' =>
      GetDatasetResultPropertiesUnionAsNetezzaTableDatasetResponse(
        NetezzaTableDatasetResponse.fromMap(map),
      ),
    'ODataResource' =>
      GetDatasetResultPropertiesUnionAsODataResourceDatasetResponse(
        ODataResourceDatasetResponse.fromMap(map),
      ),
    'OdbcTable' => GetDatasetResultPropertiesUnionAsOdbcTableDatasetResponse(
      OdbcTableDatasetResponse.fromMap(map),
    ),
    'Office365Table' =>
      GetDatasetResultPropertiesUnionAsOffice365DatasetResponse(
        Office365DatasetResponse.fromMap(map),
      ),
    'OracleServiceCloudObject' =>
      GetDatasetResultPropertiesUnionAsOracleServiceCloudObjectDatasetResponse(
        OracleServiceCloudObjectDatasetResponse.fromMap(map),
      ),
    'OracleTable' =>
      GetDatasetResultPropertiesUnionAsOracleTableDatasetResponse(
        OracleTableDatasetResponse.fromMap(map),
      ),
    'Orc' => GetDatasetResultPropertiesUnionAsOrcDatasetResponse(
      OrcDatasetResponse.fromMap(map),
    ),
    'Parquet' => GetDatasetResultPropertiesUnionAsParquetDatasetResponse(
      ParquetDatasetResponse.fromMap(map),
    ),
    'PaypalObject' =>
      GetDatasetResultPropertiesUnionAsPaypalObjectDatasetResponse(
        PaypalObjectDatasetResponse.fromMap(map),
      ),
    'PhoenixObject' =>
      GetDatasetResultPropertiesUnionAsPhoenixObjectDatasetResponse(
        PhoenixObjectDatasetResponse.fromMap(map),
      ),
    'PostgreSqlTable' =>
      GetDatasetResultPropertiesUnionAsPostgreSqlTableDatasetResponse(
        PostgreSqlTableDatasetResponse.fromMap(map),
      ),
    'PostgreSqlV2Table' =>
      GetDatasetResultPropertiesUnionAsPostgreSqlV2TableDatasetResponse(
        PostgreSqlV2TableDatasetResponse.fromMap(map),
      ),
    'PrestoObject' =>
      GetDatasetResultPropertiesUnionAsPrestoObjectDatasetResponse(
        PrestoObjectDatasetResponse.fromMap(map),
      ),
    'QuickBooksObject' =>
      GetDatasetResultPropertiesUnionAsQuickBooksObjectDatasetResponse(
        QuickBooksObjectDatasetResponse.fromMap(map),
      ),
    'RelationalTable' =>
      GetDatasetResultPropertiesUnionAsRelationalTableDatasetResponse(
        RelationalTableDatasetResponse.fromMap(map),
      ),
    'ResponsysObject' =>
      GetDatasetResultPropertiesUnionAsResponsysObjectDatasetResponse(
        ResponsysObjectDatasetResponse.fromMap(map),
      ),
    'RestResource' =>
      GetDatasetResultPropertiesUnionAsRestResourceDatasetResponse(
        RestResourceDatasetResponse.fromMap(map),
      ),
    'SalesforceMarketingCloudObject' =>
      GetDatasetResultPropertiesUnionAsSalesforceMarketingCloudObjectDatasetResponse(
        SalesforceMarketingCloudObjectDatasetResponse.fromMap(map),
      ),
    'SalesforceObject' =>
      GetDatasetResultPropertiesUnionAsSalesforceObjectDatasetResponse(
        SalesforceObjectDatasetResponse.fromMap(map),
      ),
    'SalesforceServiceCloudObject' =>
      GetDatasetResultPropertiesUnionAsSalesforceServiceCloudObjectDatasetResponse(
        SalesforceServiceCloudObjectDatasetResponse.fromMap(map),
      ),
    'SalesforceServiceCloudV2Object' =>
      GetDatasetResultPropertiesUnionAsSalesforceServiceCloudV2ObjectDatasetResponse(
        SalesforceServiceCloudV2ObjectDatasetResponse.fromMap(map),
      ),
    'SalesforceV2Object' =>
      GetDatasetResultPropertiesUnionAsSalesforceV2ObjectDatasetResponse(
        SalesforceV2ObjectDatasetResponse.fromMap(map),
      ),
    'SapBwCube' => GetDatasetResultPropertiesUnionAsSapBwCubeDatasetResponse(
      SapBwCubeDatasetResponse.fromMap(map),
    ),
    'SapCloudForCustomerResource' =>
      GetDatasetResultPropertiesUnionAsSapCloudForCustomerResourceDatasetResponse(
        SapCloudForCustomerResourceDatasetResponse.fromMap(map),
      ),
    'SapEccResource' =>
      GetDatasetResultPropertiesUnionAsSapEccResourceDatasetResponse(
        SapEccResourceDatasetResponse.fromMap(map),
      ),
    'SapHanaTable' =>
      GetDatasetResultPropertiesUnionAsSapHanaTableDatasetResponse(
        SapHanaTableDatasetResponse.fromMap(map),
      ),
    'SapOdpResource' =>
      GetDatasetResultPropertiesUnionAsSapOdpResourceDatasetResponse(
        SapOdpResourceDatasetResponse.fromMap(map),
      ),
    'SapOpenHubTable' =>
      GetDatasetResultPropertiesUnionAsSapOpenHubTableDatasetResponse(
        SapOpenHubTableDatasetResponse.fromMap(map),
      ),
    'SapTableResource' =>
      GetDatasetResultPropertiesUnionAsSapTableResourceDatasetResponse(
        SapTableResourceDatasetResponse.fromMap(map),
      ),
    'ServiceNowObject' =>
      GetDatasetResultPropertiesUnionAsServiceNowObjectDatasetResponse(
        ServiceNowObjectDatasetResponse.fromMap(map),
      ),
    'ServiceNowV2Object' =>
      GetDatasetResultPropertiesUnionAsServiceNowV2ObjectDatasetResponse(
        ServiceNowV2ObjectDatasetResponse.fromMap(map),
      ),
    'SharePointOnlineListResource' =>
      GetDatasetResultPropertiesUnionAsSharePointOnlineListResourceDatasetResponse(
        SharePointOnlineListResourceDatasetResponse.fromMap(map),
      ),
    'ShopifyObject' =>
      GetDatasetResultPropertiesUnionAsShopifyObjectDatasetResponse(
        ShopifyObjectDatasetResponse.fromMap(map),
      ),
    'SnowflakeTable' =>
      GetDatasetResultPropertiesUnionAsSnowflakeDatasetResponse(
        SnowflakeDatasetResponse.fromMap(map),
      ),
    'SnowflakeV2Table' =>
      GetDatasetResultPropertiesUnionAsSnowflakeV2DatasetResponse(
        SnowflakeV2DatasetResponse.fromMap(map),
      ),
    'SparkObject' =>
      GetDatasetResultPropertiesUnionAsSparkObjectDatasetResponse(
        SparkObjectDatasetResponse.fromMap(map),
      ),
    'SqlServerTable' =>
      GetDatasetResultPropertiesUnionAsSqlServerTableDatasetResponse(
        SqlServerTableDatasetResponse.fromMap(map),
      ),
    'SquareObject' =>
      GetDatasetResultPropertiesUnionAsSquareObjectDatasetResponse(
        SquareObjectDatasetResponse.fromMap(map),
      ),
    'SybaseTable' =>
      GetDatasetResultPropertiesUnionAsSybaseTableDatasetResponse(
        SybaseTableDatasetResponse.fromMap(map),
      ),
    'TeradataTable' =>
      GetDatasetResultPropertiesUnionAsTeradataTableDatasetResponse(
        TeradataTableDatasetResponse.fromMap(map),
      ),
    'VerticaTable' =>
      GetDatasetResultPropertiesUnionAsVerticaTableDatasetResponse(
        VerticaTableDatasetResponse.fromMap(map),
      ),
    'WarehouseTable' =>
      GetDatasetResultPropertiesUnionAsWarehouseTableDatasetResponse(
        WarehouseTableDatasetResponse.fromMap(map),
      ),
    'WebTable' => GetDatasetResultPropertiesUnionAsWebTableDatasetResponse(
      WebTableDatasetResponse.fromMap(map),
    ),
    'XeroObject' => GetDatasetResultPropertiesUnionAsXeroObjectDatasetResponse(
      XeroObjectDatasetResponse.fromMap(map),
    ),
    'Xml' => GetDatasetResultPropertiesUnionAsXmlDatasetResponse(
      XmlDatasetResponse.fromMap(map),
    ),
    'ZohoObject' => GetDatasetResultPropertiesUnionAsZohoObjectDatasetResponse(
      ZohoObjectDatasetResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown GetDatasetResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetDatasetResultPropertiesUnionAsAmazonMWSObjectDatasetResponse(
  final AmazonMWSObjectDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AmazonMWSObject', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsAmazonRdsForOracleTableDatasetResponse(
  final AmazonRdsForOracleTableDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonRdsForOracleTable',
    ...value.toMap(),
  };
}

final class const GetDatasetResultPropertiesUnionAsAmazonRdsForSqlServerTableDatasetResponse(
  final AmazonRdsForSqlServerTableDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonRdsForSqlServerTable',
    ...value.toMap(),
  };
}

final class const GetDatasetResultPropertiesUnionAsAmazonRedshiftTableDatasetResponse(
  final AmazonRedshiftTableDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonRedshiftTable',
    ...value.toMap(),
  };
}

final class const GetDatasetResultPropertiesUnionAsAmazonS3DatasetResponse(
  final AmazonS3DatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AmazonS3Object', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsAvroDatasetResponse(
  final AvroDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Avro', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsAzureBlobDatasetResponse(
  final AzureBlobDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureBlob', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsAzureBlobFSDatasetResponse(
  final AzureBlobFSDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureBlobFSFile', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsAzureDataExplorerTableDatasetResponse(
  final AzureDataExplorerTableDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataExplorerTable',
    ...value.toMap(),
  };
}

final class const GetDatasetResultPropertiesUnionAsAzureDataLakeStoreDatasetResponse(
  final AzureDataLakeStoreDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataLakeStoreFile',
    ...value.toMap(),
  };
}

final class const GetDatasetResultPropertiesUnionAsAzureDatabricksDeltaLakeDatasetResponse(
  final AzureDatabricksDeltaLakeDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDatabricksDeltaLakeDataset',
    ...value.toMap(),
  };
}

final class const GetDatasetResultPropertiesUnionAsAzureMariaDBTableDatasetResponse(
  final AzureMariaDBTableDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMariaDBTable',
    ...value.toMap(),
  };
}

final class const GetDatasetResultPropertiesUnionAsAzureMySqlTableDatasetResponse(
  final AzureMySqlTableDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureMySqlTable', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsAzurePostgreSqlTableDatasetResponse(
  final AzurePostgreSqlTableDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzurePostgreSqlTable',
    ...value.toMap(),
  };
}

final class const GetDatasetResultPropertiesUnionAsAzureSearchIndexDatasetResponse(
  final AzureSearchIndexDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureSearchIndex',
    ...value.toMap(),
  };
}

final class const GetDatasetResultPropertiesUnionAsAzureSqlDWTableDatasetResponse(
  final AzureSqlDWTableDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureSqlDWTable', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsAzureSqlMITableDatasetResponse(
  final AzureSqlMITableDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureSqlMITable', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsAzureSqlTableDatasetResponse(
  final AzureSqlTableDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureSqlTable', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsAzureTableDatasetResponse(
  final AzureTableDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureTable', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsBinaryDatasetResponse(
  final BinaryDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Binary', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsCassandraTableDatasetResponse(
  final CassandraTableDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'CassandraTable', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsCommonDataServiceForAppsEntityDatasetResponse(
  final CommonDataServiceForAppsEntityDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'CommonDataServiceForAppsEntity',
    ...value.toMap(),
  };
}

final class const GetDatasetResultPropertiesUnionAsConcurObjectDatasetResponse(
  final ConcurObjectDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ConcurObject', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsCosmosDbMongoDbApiCollectionDatasetResponse(
  final CosmosDbMongoDbApiCollectionDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'CosmosDbMongoDbApiCollection',
    ...value.toMap(),
  };
}

final class const GetDatasetResultPropertiesUnionAsCosmosDbSqlApiCollectionDatasetResponse(
  final CosmosDbSqlApiCollectionDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'CosmosDbSqlApiCollection',
    ...value.toMap(),
  };
}

final class const GetDatasetResultPropertiesUnionAsCouchbaseTableDatasetResponse(
  final CouchbaseTableDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'CouchbaseTable', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsCustomDatasetResponse(
  final CustomDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'CustomDataset', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsDb2TableDatasetResponse(
  final Db2TableDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Db2Table', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsDelimitedTextDatasetResponse(
  final DelimitedTextDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'DelimitedText', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsDocumentDbCollectionDatasetResponse(
  final DocumentDbCollectionDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DocumentDbCollection',
    ...value.toMap(),
  };
}

final class const GetDatasetResultPropertiesUnionAsDrillTableDatasetResponse(
  final DrillTableDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'DrillTable', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsDynamicsAXResourceDatasetResponse(
  final DynamicsAXResourceDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DynamicsAXResource',
    ...value.toMap(),
  };
}

final class const GetDatasetResultPropertiesUnionAsDynamicsCrmEntityDatasetResponse(
  final DynamicsCrmEntityDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DynamicsCrmEntity',
    ...value.toMap(),
  };
}

final class const GetDatasetResultPropertiesUnionAsDynamicsEntityDatasetResponse(
  final DynamicsEntityDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'DynamicsEntity', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsEloquaObjectDatasetResponse(
  final EloquaObjectDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'EloquaObject', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsExcelDatasetResponse(
  final ExcelDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Excel', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsFileShareDatasetResponse(
  final FileShareDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'FileShare', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsGoogleAdWordsObjectDatasetResponse(
  final GoogleAdWordsObjectDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GoogleAdWordsObject',
    ...value.toMap(),
  };
}

final class const GetDatasetResultPropertiesUnionAsGoogleBigQueryObjectDatasetResponse(
  final GoogleBigQueryObjectDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GoogleBigQueryObject',
    ...value.toMap(),
  };
}

final class const GetDatasetResultPropertiesUnionAsGoogleBigQueryV2ObjectDatasetResponse(
  final GoogleBigQueryV2ObjectDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GoogleBigQueryV2Object',
    ...value.toMap(),
  };
}

final class const GetDatasetResultPropertiesUnionAsGreenplumTableDatasetResponse(
  final GreenplumTableDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'GreenplumTable', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsHBaseObjectDatasetResponse(
  final HBaseObjectDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HBaseObject', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsHiveObjectDatasetResponse(
  final HiveObjectDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HiveObject', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsHttpDatasetResponse(
  final HttpDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HttpFile', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsHubspotObjectDatasetResponse(
  final HubspotObjectDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HubspotObject', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsIcebergDatasetResponse(
  final IcebergDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Iceberg', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsImpalaObjectDatasetResponse(
  final ImpalaObjectDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ImpalaObject', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsInformixTableDatasetResponse(
  final InformixTableDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'InformixTable', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsJiraObjectDatasetResponse(
  final JiraObjectDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'JiraObject', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsJsonDatasetResponse(
  final JsonDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Json', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsLakeHouseTableDatasetResponse(
  final LakeHouseTableDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'LakehouseTable', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsMagentoObjectDatasetResponse(
  final MagentoObjectDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MagentoObject', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsMariaDBTableDatasetResponse(
  final MariaDBTableDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MariaDBTable', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsMarketoObjectDatasetResponse(
  final MarketoObjectDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MarketoObject', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsMicrosoftAccessTableDatasetResponse(
  final MicrosoftAccessTableDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'MicrosoftAccessTable',
    ...value.toMap(),
  };
}

final class const GetDatasetResultPropertiesUnionAsMongoDbAtlasCollectionDatasetResponse(
  final MongoDbAtlasCollectionDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'MongoDbAtlasCollection',
    ...value.toMap(),
  };
}

final class const GetDatasetResultPropertiesUnionAsMongoDbCollectionDatasetResponse(
  final MongoDbCollectionDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'MongoDbCollection',
    ...value.toMap(),
  };
}

final class const GetDatasetResultPropertiesUnionAsMongoDbV2CollectionDatasetResponse(
  final MongoDbV2CollectionDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'MongoDbV2Collection',
    ...value.toMap(),
  };
}

final class const GetDatasetResultPropertiesUnionAsMySqlTableDatasetResponse(
  final MySqlTableDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MySqlTable', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsNetezzaTableDatasetResponse(
  final NetezzaTableDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'NetezzaTable', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsODataResourceDatasetResponse(
  final ODataResourceDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ODataResource', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsOdbcTableDatasetResponse(
  final OdbcTableDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'OdbcTable', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsOffice365DatasetResponse(
  final Office365DatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Office365Table', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsOracleServiceCloudObjectDatasetResponse(
  final OracleServiceCloudObjectDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'OracleServiceCloudObject',
    ...value.toMap(),
  };
}

final class const GetDatasetResultPropertiesUnionAsOracleTableDatasetResponse(
  final OracleTableDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'OracleTable', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsOrcDatasetResponse(
  final OrcDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Orc', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsParquetDatasetResponse(
  final ParquetDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Parquet', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsPaypalObjectDatasetResponse(
  final PaypalObjectDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'PaypalObject', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsPhoenixObjectDatasetResponse(
  final PhoenixObjectDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'PhoenixObject', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsPostgreSqlTableDatasetResponse(
  final PostgreSqlTableDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'PostgreSqlTable', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsPostgreSqlV2TableDatasetResponse(
  final PostgreSqlV2TableDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'PostgreSqlV2Table',
    ...value.toMap(),
  };
}

final class const GetDatasetResultPropertiesUnionAsPrestoObjectDatasetResponse(
  final PrestoObjectDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'PrestoObject', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsQuickBooksObjectDatasetResponse(
  final QuickBooksObjectDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'QuickBooksObject',
    ...value.toMap(),
  };
}

final class const GetDatasetResultPropertiesUnionAsRelationalTableDatasetResponse(
  final RelationalTableDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'RelationalTable', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsResponsysObjectDatasetResponse(
  final ResponsysObjectDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ResponsysObject', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsRestResourceDatasetResponse(
  final RestResourceDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'RestResource', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsSalesforceMarketingCloudObjectDatasetResponse(
  final SalesforceMarketingCloudObjectDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SalesforceMarketingCloudObject',
    ...value.toMap(),
  };
}

final class const GetDatasetResultPropertiesUnionAsSalesforceObjectDatasetResponse(
  final SalesforceObjectDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SalesforceObject',
    ...value.toMap(),
  };
}

final class const GetDatasetResultPropertiesUnionAsSalesforceServiceCloudObjectDatasetResponse(
  final SalesforceServiceCloudObjectDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SalesforceServiceCloudObject',
    ...value.toMap(),
  };
}

final class const GetDatasetResultPropertiesUnionAsSalesforceServiceCloudV2ObjectDatasetResponse(
  final SalesforceServiceCloudV2ObjectDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SalesforceServiceCloudV2Object',
    ...value.toMap(),
  };
}

final class const GetDatasetResultPropertiesUnionAsSalesforceV2ObjectDatasetResponse(
  final SalesforceV2ObjectDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SalesforceV2Object',
    ...value.toMap(),
  };
}

final class const GetDatasetResultPropertiesUnionAsSapBwCubeDatasetResponse(
  final SapBwCubeDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SapBwCube', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsSapCloudForCustomerResourceDatasetResponse(
  final SapCloudForCustomerResourceDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SapCloudForCustomerResource',
    ...value.toMap(),
  };
}

final class const GetDatasetResultPropertiesUnionAsSapEccResourceDatasetResponse(
  final SapEccResourceDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SapEccResource', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsSapHanaTableDatasetResponse(
  final SapHanaTableDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SapHanaTable', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsSapOdpResourceDatasetResponse(
  final SapOdpResourceDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SapOdpResource', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsSapOpenHubTableDatasetResponse(
  final SapOpenHubTableDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SapOpenHubTable', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsSapTableResourceDatasetResponse(
  final SapTableResourceDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SapTableResource',
    ...value.toMap(),
  };
}

final class const GetDatasetResultPropertiesUnionAsServiceNowObjectDatasetResponse(
  final ServiceNowObjectDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ServiceNowObject',
    ...value.toMap(),
  };
}

final class const GetDatasetResultPropertiesUnionAsServiceNowV2ObjectDatasetResponse(
  final ServiceNowV2ObjectDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ServiceNowV2Object',
    ...value.toMap(),
  };
}

final class const GetDatasetResultPropertiesUnionAsSharePointOnlineListResourceDatasetResponse(
  final SharePointOnlineListResourceDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SharePointOnlineListResource',
    ...value.toMap(),
  };
}

final class const GetDatasetResultPropertiesUnionAsShopifyObjectDatasetResponse(
  final ShopifyObjectDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ShopifyObject', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsSnowflakeDatasetResponse(
  final SnowflakeDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SnowflakeTable', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsSnowflakeV2DatasetResponse(
  final SnowflakeV2DatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SnowflakeV2Table',
    ...value.toMap(),
  };
}

final class const GetDatasetResultPropertiesUnionAsSparkObjectDatasetResponse(
  final SparkObjectDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SparkObject', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsSqlServerTableDatasetResponse(
  final SqlServerTableDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SqlServerTable', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsSquareObjectDatasetResponse(
  final SquareObjectDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SquareObject', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsSybaseTableDatasetResponse(
  final SybaseTableDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SybaseTable', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsTeradataTableDatasetResponse(
  final TeradataTableDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'TeradataTable', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsVerticaTableDatasetResponse(
  final VerticaTableDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'VerticaTable', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsWarehouseTableDatasetResponse(
  final WarehouseTableDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'WarehouseTable', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsWebTableDatasetResponse(
  final WebTableDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'WebTable', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsXeroObjectDatasetResponse(
  final XeroObjectDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'XeroObject', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsXmlDatasetResponse(
  final XmlDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Xml', ...value.toMap()};
}

final class const GetDatasetResultPropertiesUnionAsZohoObjectDatasetResponse(
  final ZohoObjectDatasetResponse value,
) extends GetDatasetResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ZohoObject', ...value.toMap()};
}
