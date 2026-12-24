import 'package:pulumi/pulumi.dart' as pulumi;

import 'amazon_mwsobject_dataset.dart';
import 'amazon_rds_for_oracle_table_dataset.dart';
import 'amazon_rds_for_sql_server_table_dataset.dart';
import 'amazon_redshift_table_dataset.dart';
import 'amazon_s3_dataset.dart';
import 'avro_dataset.dart';
import 'azure_blob_dataset.dart';
import 'azure_blob_fsdataset.dart';
import 'azure_data_explorer_table_dataset.dart';
import 'azure_data_lake_store_dataset.dart';
import 'azure_databricks_delta_lake_dataset.dart';
import 'azure_maria_dbtable_dataset.dart';
import 'azure_my_sql_table_dataset.dart';
import 'azure_postgre_sql_table_dataset.dart';
import 'azure_search_index_dataset.dart';
import 'azure_sql_dwtable_dataset.dart';
import 'azure_sql_mitable_dataset.dart';
import 'azure_sql_table_dataset.dart';
import 'azure_table_dataset.dart';
import 'binary_dataset.dart';
import 'cassandra_table_dataset.dart';
import 'common_data_service_for_apps_entity_dataset.dart';
import 'concur_object_dataset.dart';
import 'cosmos_db_mongo_db_api_collection_dataset.dart';
import 'cosmos_db_sql_api_collection_dataset.dart';
import 'couchbase_table_dataset.dart';
import 'custom_dataset.dart';
import 'db2_table_dataset.dart';
import 'delimited_text_dataset.dart';
import 'document_db_collection_dataset.dart';
import 'drill_table_dataset.dart';
import 'dynamics_axresource_dataset.dart';
import 'dynamics_crm_entity_dataset.dart';
import 'dynamics_entity_dataset.dart';
import 'eloqua_object_dataset.dart';
import 'excel_dataset.dart';
import 'file_share_dataset.dart';
import 'google_ad_words_object_dataset.dart';
import 'google_big_query_object_dataset.dart';
import 'google_big_query_v2_object_dataset.dart';
import 'greenplum_table_dataset.dart';
import 'hbase_object_dataset.dart';
import 'hive_object_dataset.dart';
import 'http_dataset.dart';
import 'hubspot_object_dataset.dart';
import 'iceberg_dataset.dart';
import 'impala_object_dataset.dart';
import 'informix_table_dataset.dart';
import 'jira_object_dataset.dart';
import 'json_dataset.dart';
import 'lake_house_table_dataset.dart';
import 'magento_object_dataset.dart';
import 'maria_dbtable_dataset.dart';
import 'marketo_object_dataset.dart';
import 'microsoft_access_table_dataset.dart';
import 'mongo_db_atlas_collection_dataset.dart';
import 'mongo_db_collection_dataset.dart';
import 'mongo_db_v2_collection_dataset.dart';
import 'my_sql_table_dataset.dart';
import 'netezza_table_dataset.dart';
import 'odata_resource_dataset.dart';
import 'odbc_table_dataset.dart';
import 'office365_dataset.dart';
import 'oracle_service_cloud_object_dataset.dart';
import 'oracle_table_dataset.dart';
import 'orc_dataset.dart';
import 'parquet_dataset.dart';
import 'paypal_object_dataset.dart';
import 'phoenix_object_dataset.dart';
import 'postgre_sql_table_dataset.dart';
import 'postgre_sql_v2_table_dataset.dart';
import 'presto_object_dataset.dart';
import 'quick_books_object_dataset.dart';
import 'relational_table_dataset.dart';
import 'responsys_object_dataset.dart';
import 'rest_resource_dataset.dart';
import 'salesforce_marketing_cloud_object_dataset.dart';
import 'salesforce_object_dataset.dart';
import 'salesforce_service_cloud_object_dataset.dart';
import 'salesforce_service_cloud_v2_object_dataset.dart';
import 'salesforce_v2_object_dataset.dart';
import 'sap_bw_cube_dataset.dart';
import 'sap_cloud_for_customer_resource_dataset.dart';
import 'sap_ecc_resource_dataset.dart';
import 'sap_hana_table_dataset.dart';
import 'sap_odp_resource_dataset.dart';
import 'sap_open_hub_table_dataset.dart';
import 'sap_table_resource_dataset.dart';
import 'service_now_object_dataset.dart';
import 'service_now_v2_object_dataset.dart';
import 'share_point_online_list_resource_dataset.dart';
import 'shopify_object_dataset.dart';
import 'snowflake_dataset.dart';
import 'snowflake_v2_dataset.dart';
import 'spark_object_dataset.dart';
import 'sql_server_table_dataset.dart';
import 'square_object_dataset.dart';
import 'sybase_table_dataset.dart';
import 'teradata_table_dataset.dart';
import 'vertica_table_dataset.dart';
import 'warehouse_table_dataset.dart';
import 'web_table_dataset.dart';
import 'xero_object_dataset.dart';
import 'xml_dataset.dart';
import 'zoho_object_dataset.dart';

/// {@template pulumi_datafactory_dataset_args_doc}
/// The set of arguments for Dataset.
/// {@endtemplate}
/// {@macro pulumi_datafactory_dataset_args_doc}
class const DatasetArgs({
  /// The dataset name.
  final pulumi.Input<String?>? datasetName,

  /// The factory name.
  required final pulumi.Input<String> factoryName,

  /// Dataset properties.
  required final pulumi.Input<dynamic> properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  /// Typed view of [properties].
  pulumi.Output<DatasetArgsPropertiesUnion> get propertiesValue =>
      pulumi.decodeUnionInput<DatasetArgsPropertiesUnion>(
        properties,
        DatasetArgsPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasetName': ?datasetName,
      'factoryName': factoryName,
      'properties': properties,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasetName: pulumi.decodeOptionalInput(
        map['datasetName'],
        pulumi.decodeString,
      ),
      factoryName: pulumi.decodeInput(map['factoryName'], pulumi.decodeString),
      properties: pulumi.decodeInput(map['properties'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class DatasetArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DatasetArgsPropertiesUnion item => item,
    AmazonMWSObjectDataset item =>
      DatasetArgsPropertiesUnionAsAmazonMWSObjectDataset(item),
    AmazonRdsForOracleTableDataset item =>
      DatasetArgsPropertiesUnionAsAmazonRdsForOracleTableDataset(item),
    AmazonRdsForSqlServerTableDataset item =>
      DatasetArgsPropertiesUnionAsAmazonRdsForSqlServerTableDataset(item),
    AmazonRedshiftTableDataset item =>
      DatasetArgsPropertiesUnionAsAmazonRedshiftTableDataset(item),
    AmazonS3Dataset item => DatasetArgsPropertiesUnionAsAmazonS3Dataset(item),
    AvroDataset item => DatasetArgsPropertiesUnionAsAvroDataset(item),
    AzureBlobDataset item => DatasetArgsPropertiesUnionAsAzureBlobDataset(item),
    AzureBlobFSDataset item => DatasetArgsPropertiesUnionAsAzureBlobFSDataset(
      item,
    ),
    AzureDataExplorerTableDataset item =>
      DatasetArgsPropertiesUnionAsAzureDataExplorerTableDataset(item),
    AzureDataLakeStoreDataset item =>
      DatasetArgsPropertiesUnionAsAzureDataLakeStoreDataset(item),
    AzureDatabricksDeltaLakeDataset item =>
      DatasetArgsPropertiesUnionAsAzureDatabricksDeltaLakeDataset(item),
    AzureMariaDBTableDataset item =>
      DatasetArgsPropertiesUnionAsAzureMariaDBTableDataset(item),
    AzureMySqlTableDataset item =>
      DatasetArgsPropertiesUnionAsAzureMySqlTableDataset(item),
    AzurePostgreSqlTableDataset item =>
      DatasetArgsPropertiesUnionAsAzurePostgreSqlTableDataset(item),
    AzureSearchIndexDataset item =>
      DatasetArgsPropertiesUnionAsAzureSearchIndexDataset(item),
    AzureSqlDWTableDataset item =>
      DatasetArgsPropertiesUnionAsAzureSqlDWTableDataset(item),
    AzureSqlMITableDataset item =>
      DatasetArgsPropertiesUnionAsAzureSqlMITableDataset(item),
    AzureSqlTableDataset item =>
      DatasetArgsPropertiesUnionAsAzureSqlTableDataset(item),
    AzureTableDataset item => DatasetArgsPropertiesUnionAsAzureTableDataset(
      item,
    ),
    BinaryDataset item => DatasetArgsPropertiesUnionAsBinaryDataset(item),
    CassandraTableDataset item =>
      DatasetArgsPropertiesUnionAsCassandraTableDataset(item),
    CommonDataServiceForAppsEntityDataset item =>
      DatasetArgsPropertiesUnionAsCommonDataServiceForAppsEntityDataset(item),
    ConcurObjectDataset item => DatasetArgsPropertiesUnionAsConcurObjectDataset(
      item,
    ),
    CosmosDbMongoDbApiCollectionDataset item =>
      DatasetArgsPropertiesUnionAsCosmosDbMongoDbApiCollectionDataset(item),
    CosmosDbSqlApiCollectionDataset item =>
      DatasetArgsPropertiesUnionAsCosmosDbSqlApiCollectionDataset(item),
    CouchbaseTableDataset item =>
      DatasetArgsPropertiesUnionAsCouchbaseTableDataset(item),
    CustomDataset item => DatasetArgsPropertiesUnionAsCustomDataset(item),
    Db2TableDataset item => DatasetArgsPropertiesUnionAsDb2TableDataset(item),
    DelimitedTextDataset item =>
      DatasetArgsPropertiesUnionAsDelimitedTextDataset(item),
    DocumentDbCollectionDataset item =>
      DatasetArgsPropertiesUnionAsDocumentDbCollectionDataset(item),
    DrillTableDataset item => DatasetArgsPropertiesUnionAsDrillTableDataset(
      item,
    ),
    DynamicsAXResourceDataset item =>
      DatasetArgsPropertiesUnionAsDynamicsAXResourceDataset(item),
    DynamicsCrmEntityDataset item =>
      DatasetArgsPropertiesUnionAsDynamicsCrmEntityDataset(item),
    DynamicsEntityDataset item =>
      DatasetArgsPropertiesUnionAsDynamicsEntityDataset(item),
    EloquaObjectDataset item => DatasetArgsPropertiesUnionAsEloquaObjectDataset(
      item,
    ),
    ExcelDataset item => DatasetArgsPropertiesUnionAsExcelDataset(item),
    FileShareDataset item => DatasetArgsPropertiesUnionAsFileShareDataset(item),
    GoogleAdWordsObjectDataset item =>
      DatasetArgsPropertiesUnionAsGoogleAdWordsObjectDataset(item),
    GoogleBigQueryObjectDataset item =>
      DatasetArgsPropertiesUnionAsGoogleBigQueryObjectDataset(item),
    GoogleBigQueryV2ObjectDataset item =>
      DatasetArgsPropertiesUnionAsGoogleBigQueryV2ObjectDataset(item),
    GreenplumTableDataset item =>
      DatasetArgsPropertiesUnionAsGreenplumTableDataset(item),
    HBaseObjectDataset item => DatasetArgsPropertiesUnionAsHBaseObjectDataset(
      item,
    ),
    HiveObjectDataset item => DatasetArgsPropertiesUnionAsHiveObjectDataset(
      item,
    ),
    HttpDataset item => DatasetArgsPropertiesUnionAsHttpDataset(item),
    HubspotObjectDataset item =>
      DatasetArgsPropertiesUnionAsHubspotObjectDataset(item),
    IcebergDataset item => DatasetArgsPropertiesUnionAsIcebergDataset(item),
    ImpalaObjectDataset item => DatasetArgsPropertiesUnionAsImpalaObjectDataset(
      item,
    ),
    InformixTableDataset item =>
      DatasetArgsPropertiesUnionAsInformixTableDataset(item),
    JiraObjectDataset item => DatasetArgsPropertiesUnionAsJiraObjectDataset(
      item,
    ),
    JsonDataset item => DatasetArgsPropertiesUnionAsJsonDataset(item),
    LakeHouseTableDataset item =>
      DatasetArgsPropertiesUnionAsLakeHouseTableDataset(item),
    MagentoObjectDataset item =>
      DatasetArgsPropertiesUnionAsMagentoObjectDataset(item),
    MariaDBTableDataset item => DatasetArgsPropertiesUnionAsMariaDBTableDataset(
      item,
    ),
    MarketoObjectDataset item =>
      DatasetArgsPropertiesUnionAsMarketoObjectDataset(item),
    MicrosoftAccessTableDataset item =>
      DatasetArgsPropertiesUnionAsMicrosoftAccessTableDataset(item),
    MongoDbAtlasCollectionDataset item =>
      DatasetArgsPropertiesUnionAsMongoDbAtlasCollectionDataset(item),
    MongoDbCollectionDataset item =>
      DatasetArgsPropertiesUnionAsMongoDbCollectionDataset(item),
    MongoDbV2CollectionDataset item =>
      DatasetArgsPropertiesUnionAsMongoDbV2CollectionDataset(item),
    MySqlTableDataset item => DatasetArgsPropertiesUnionAsMySqlTableDataset(
      item,
    ),
    NetezzaTableDataset item => DatasetArgsPropertiesUnionAsNetezzaTableDataset(
      item,
    ),
    ODataResourceDataset item =>
      DatasetArgsPropertiesUnionAsODataResourceDataset(item),
    OdbcTableDataset item => DatasetArgsPropertiesUnionAsOdbcTableDataset(item),
    Office365Dataset item => DatasetArgsPropertiesUnionAsOffice365Dataset(item),
    OracleServiceCloudObjectDataset item =>
      DatasetArgsPropertiesUnionAsOracleServiceCloudObjectDataset(item),
    OracleTableDataset item => DatasetArgsPropertiesUnionAsOracleTableDataset(
      item,
    ),
    OrcDataset item => DatasetArgsPropertiesUnionAsOrcDataset(item),
    ParquetDataset item => DatasetArgsPropertiesUnionAsParquetDataset(item),
    PaypalObjectDataset item => DatasetArgsPropertiesUnionAsPaypalObjectDataset(
      item,
    ),
    PhoenixObjectDataset item =>
      DatasetArgsPropertiesUnionAsPhoenixObjectDataset(item),
    PostgreSqlTableDataset item =>
      DatasetArgsPropertiesUnionAsPostgreSqlTableDataset(item),
    PostgreSqlV2TableDataset item =>
      DatasetArgsPropertiesUnionAsPostgreSqlV2TableDataset(item),
    PrestoObjectDataset item => DatasetArgsPropertiesUnionAsPrestoObjectDataset(
      item,
    ),
    QuickBooksObjectDataset item =>
      DatasetArgsPropertiesUnionAsQuickBooksObjectDataset(item),
    RelationalTableDataset item =>
      DatasetArgsPropertiesUnionAsRelationalTableDataset(item),
    ResponsysObjectDataset item =>
      DatasetArgsPropertiesUnionAsResponsysObjectDataset(item),
    RestResourceDataset item => DatasetArgsPropertiesUnionAsRestResourceDataset(
      item,
    ),
    SalesforceMarketingCloudObjectDataset item =>
      DatasetArgsPropertiesUnionAsSalesforceMarketingCloudObjectDataset(item),
    SalesforceObjectDataset item =>
      DatasetArgsPropertiesUnionAsSalesforceObjectDataset(item),
    SalesforceServiceCloudObjectDataset item =>
      DatasetArgsPropertiesUnionAsSalesforceServiceCloudObjectDataset(item),
    SalesforceServiceCloudV2ObjectDataset item =>
      DatasetArgsPropertiesUnionAsSalesforceServiceCloudV2ObjectDataset(item),
    SalesforceV2ObjectDataset item =>
      DatasetArgsPropertiesUnionAsSalesforceV2ObjectDataset(item),
    SapBwCubeDataset item => DatasetArgsPropertiesUnionAsSapBwCubeDataset(item),
    SapCloudForCustomerResourceDataset item =>
      DatasetArgsPropertiesUnionAsSapCloudForCustomerResourceDataset(item),
    SapEccResourceDataset item =>
      DatasetArgsPropertiesUnionAsSapEccResourceDataset(item),
    SapHanaTableDataset item => DatasetArgsPropertiesUnionAsSapHanaTableDataset(
      item,
    ),
    SapOdpResourceDataset item =>
      DatasetArgsPropertiesUnionAsSapOdpResourceDataset(item),
    SapOpenHubTableDataset item =>
      DatasetArgsPropertiesUnionAsSapOpenHubTableDataset(item),
    SapTableResourceDataset item =>
      DatasetArgsPropertiesUnionAsSapTableResourceDataset(item),
    ServiceNowObjectDataset item =>
      DatasetArgsPropertiesUnionAsServiceNowObjectDataset(item),
    ServiceNowV2ObjectDataset item =>
      DatasetArgsPropertiesUnionAsServiceNowV2ObjectDataset(item),
    SharePointOnlineListResourceDataset item =>
      DatasetArgsPropertiesUnionAsSharePointOnlineListResourceDataset(item),
    ShopifyObjectDataset item =>
      DatasetArgsPropertiesUnionAsShopifyObjectDataset(item),
    SnowflakeDataset item => DatasetArgsPropertiesUnionAsSnowflakeDataset(item),
    SnowflakeV2Dataset item => DatasetArgsPropertiesUnionAsSnowflakeV2Dataset(
      item,
    ),
    SparkObjectDataset item => DatasetArgsPropertiesUnionAsSparkObjectDataset(
      item,
    ),
    SqlServerTableDataset item =>
      DatasetArgsPropertiesUnionAsSqlServerTableDataset(item),
    SquareObjectDataset item => DatasetArgsPropertiesUnionAsSquareObjectDataset(
      item,
    ),
    SybaseTableDataset item => DatasetArgsPropertiesUnionAsSybaseTableDataset(
      item,
    ),
    TeradataTableDataset item =>
      DatasetArgsPropertiesUnionAsTeradataTableDataset(item),
    VerticaTableDataset item => DatasetArgsPropertiesUnionAsVerticaTableDataset(
      item,
    ),
    WarehouseTableDataset item =>
      DatasetArgsPropertiesUnionAsWarehouseTableDataset(item),
    WebTableDataset item => DatasetArgsPropertiesUnionAsWebTableDataset(item),
    XeroObjectDataset item => DatasetArgsPropertiesUnionAsXeroObjectDataset(
      item,
    ),
    XmlDataset item => DatasetArgsPropertiesUnionAsXmlDataset(item),
    ZohoObjectDataset item => DatasetArgsPropertiesUnionAsZohoObjectDataset(
      item,
    ),
    Map map => pulumi.decodeObject(map, DatasetArgsPropertiesUnion.fromMap),
    _ => throw FormatException('Invalid DatasetArgsPropertiesUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AmazonMWSObject' => DatasetArgsPropertiesUnionAsAmazonMWSObjectDataset(
      AmazonMWSObjectDataset.fromMap(map),
    ),
    'AmazonRdsForOracleTable' =>
      DatasetArgsPropertiesUnionAsAmazonRdsForOracleTableDataset(
        AmazonRdsForOracleTableDataset.fromMap(map),
      ),
    'AmazonRdsForSqlServerTable' =>
      DatasetArgsPropertiesUnionAsAmazonRdsForSqlServerTableDataset(
        AmazonRdsForSqlServerTableDataset.fromMap(map),
      ),
    'AmazonRedshiftTable' =>
      DatasetArgsPropertiesUnionAsAmazonRedshiftTableDataset(
        AmazonRedshiftTableDataset.fromMap(map),
      ),
    'AmazonS3Object' => DatasetArgsPropertiesUnionAsAmazonS3Dataset(
      AmazonS3Dataset.fromMap(map),
    ),
    'Avro' => DatasetArgsPropertiesUnionAsAvroDataset(AvroDataset.fromMap(map)),
    'AzureBlob' => DatasetArgsPropertiesUnionAsAzureBlobDataset(
      AzureBlobDataset.fromMap(map),
    ),
    'AzureBlobFSFile' => DatasetArgsPropertiesUnionAsAzureBlobFSDataset(
      AzureBlobFSDataset.fromMap(map),
    ),
    'AzureDataExplorerTable' =>
      DatasetArgsPropertiesUnionAsAzureDataExplorerTableDataset(
        AzureDataExplorerTableDataset.fromMap(map),
      ),
    'AzureDataLakeStoreFile' =>
      DatasetArgsPropertiesUnionAsAzureDataLakeStoreDataset(
        AzureDataLakeStoreDataset.fromMap(map),
      ),
    'AzureDatabricksDeltaLakeDataset' =>
      DatasetArgsPropertiesUnionAsAzureDatabricksDeltaLakeDataset(
        AzureDatabricksDeltaLakeDataset.fromMap(map),
      ),
    'AzureMariaDBTable' => DatasetArgsPropertiesUnionAsAzureMariaDBTableDataset(
      AzureMariaDBTableDataset.fromMap(map),
    ),
    'AzureMySqlTable' => DatasetArgsPropertiesUnionAsAzureMySqlTableDataset(
      AzureMySqlTableDataset.fromMap(map),
    ),
    'AzurePostgreSqlTable' =>
      DatasetArgsPropertiesUnionAsAzurePostgreSqlTableDataset(
        AzurePostgreSqlTableDataset.fromMap(map),
      ),
    'AzureSearchIndex' => DatasetArgsPropertiesUnionAsAzureSearchIndexDataset(
      AzureSearchIndexDataset.fromMap(map),
    ),
    'AzureSqlDWTable' => DatasetArgsPropertiesUnionAsAzureSqlDWTableDataset(
      AzureSqlDWTableDataset.fromMap(map),
    ),
    'AzureSqlMITable' => DatasetArgsPropertiesUnionAsAzureSqlMITableDataset(
      AzureSqlMITableDataset.fromMap(map),
    ),
    'AzureSqlTable' => DatasetArgsPropertiesUnionAsAzureSqlTableDataset(
      AzureSqlTableDataset.fromMap(map),
    ),
    'AzureTable' => DatasetArgsPropertiesUnionAsAzureTableDataset(
      AzureTableDataset.fromMap(map),
    ),
    'Binary' => DatasetArgsPropertiesUnionAsBinaryDataset(
      BinaryDataset.fromMap(map),
    ),
    'CassandraTable' => DatasetArgsPropertiesUnionAsCassandraTableDataset(
      CassandraTableDataset.fromMap(map),
    ),
    'CommonDataServiceForAppsEntity' =>
      DatasetArgsPropertiesUnionAsCommonDataServiceForAppsEntityDataset(
        CommonDataServiceForAppsEntityDataset.fromMap(map),
      ),
    'ConcurObject' => DatasetArgsPropertiesUnionAsConcurObjectDataset(
      ConcurObjectDataset.fromMap(map),
    ),
    'CosmosDbMongoDbApiCollection' =>
      DatasetArgsPropertiesUnionAsCosmosDbMongoDbApiCollectionDataset(
        CosmosDbMongoDbApiCollectionDataset.fromMap(map),
      ),
    'CosmosDbSqlApiCollection' =>
      DatasetArgsPropertiesUnionAsCosmosDbSqlApiCollectionDataset(
        CosmosDbSqlApiCollectionDataset.fromMap(map),
      ),
    'CouchbaseTable' => DatasetArgsPropertiesUnionAsCouchbaseTableDataset(
      CouchbaseTableDataset.fromMap(map),
    ),
    'CustomDataset' => DatasetArgsPropertiesUnionAsCustomDataset(
      CustomDataset.fromMap(map),
    ),
    'Db2Table' => DatasetArgsPropertiesUnionAsDb2TableDataset(
      Db2TableDataset.fromMap(map),
    ),
    'DelimitedText' => DatasetArgsPropertiesUnionAsDelimitedTextDataset(
      DelimitedTextDataset.fromMap(map),
    ),
    'DocumentDbCollection' =>
      DatasetArgsPropertiesUnionAsDocumentDbCollectionDataset(
        DocumentDbCollectionDataset.fromMap(map),
      ),
    'DrillTable' => DatasetArgsPropertiesUnionAsDrillTableDataset(
      DrillTableDataset.fromMap(map),
    ),
    'DynamicsAXResource' =>
      DatasetArgsPropertiesUnionAsDynamicsAXResourceDataset(
        DynamicsAXResourceDataset.fromMap(map),
      ),
    'DynamicsCrmEntity' => DatasetArgsPropertiesUnionAsDynamicsCrmEntityDataset(
      DynamicsCrmEntityDataset.fromMap(map),
    ),
    'DynamicsEntity' => DatasetArgsPropertiesUnionAsDynamicsEntityDataset(
      DynamicsEntityDataset.fromMap(map),
    ),
    'EloquaObject' => DatasetArgsPropertiesUnionAsEloquaObjectDataset(
      EloquaObjectDataset.fromMap(map),
    ),
    'Excel' => DatasetArgsPropertiesUnionAsExcelDataset(
      ExcelDataset.fromMap(map),
    ),
    'FileShare' => DatasetArgsPropertiesUnionAsFileShareDataset(
      FileShareDataset.fromMap(map),
    ),
    'GoogleAdWordsObject' =>
      DatasetArgsPropertiesUnionAsGoogleAdWordsObjectDataset(
        GoogleAdWordsObjectDataset.fromMap(map),
      ),
    'GoogleBigQueryObject' =>
      DatasetArgsPropertiesUnionAsGoogleBigQueryObjectDataset(
        GoogleBigQueryObjectDataset.fromMap(map),
      ),
    'GoogleBigQueryV2Object' =>
      DatasetArgsPropertiesUnionAsGoogleBigQueryV2ObjectDataset(
        GoogleBigQueryV2ObjectDataset.fromMap(map),
      ),
    'GreenplumTable' => DatasetArgsPropertiesUnionAsGreenplumTableDataset(
      GreenplumTableDataset.fromMap(map),
    ),
    'HBaseObject' => DatasetArgsPropertiesUnionAsHBaseObjectDataset(
      HBaseObjectDataset.fromMap(map),
    ),
    'HiveObject' => DatasetArgsPropertiesUnionAsHiveObjectDataset(
      HiveObjectDataset.fromMap(map),
    ),
    'HttpFile' => DatasetArgsPropertiesUnionAsHttpDataset(
      HttpDataset.fromMap(map),
    ),
    'HubspotObject' => DatasetArgsPropertiesUnionAsHubspotObjectDataset(
      HubspotObjectDataset.fromMap(map),
    ),
    'Iceberg' => DatasetArgsPropertiesUnionAsIcebergDataset(
      IcebergDataset.fromMap(map),
    ),
    'ImpalaObject' => DatasetArgsPropertiesUnionAsImpalaObjectDataset(
      ImpalaObjectDataset.fromMap(map),
    ),
    'InformixTable' => DatasetArgsPropertiesUnionAsInformixTableDataset(
      InformixTableDataset.fromMap(map),
    ),
    'JiraObject' => DatasetArgsPropertiesUnionAsJiraObjectDataset(
      JiraObjectDataset.fromMap(map),
    ),
    'Json' => DatasetArgsPropertiesUnionAsJsonDataset(JsonDataset.fromMap(map)),
    'LakehouseTable' => DatasetArgsPropertiesUnionAsLakeHouseTableDataset(
      LakeHouseTableDataset.fromMap(map),
    ),
    'MagentoObject' => DatasetArgsPropertiesUnionAsMagentoObjectDataset(
      MagentoObjectDataset.fromMap(map),
    ),
    'MariaDBTable' => DatasetArgsPropertiesUnionAsMariaDBTableDataset(
      MariaDBTableDataset.fromMap(map),
    ),
    'MarketoObject' => DatasetArgsPropertiesUnionAsMarketoObjectDataset(
      MarketoObjectDataset.fromMap(map),
    ),
    'MicrosoftAccessTable' =>
      DatasetArgsPropertiesUnionAsMicrosoftAccessTableDataset(
        MicrosoftAccessTableDataset.fromMap(map),
      ),
    'MongoDbAtlasCollection' =>
      DatasetArgsPropertiesUnionAsMongoDbAtlasCollectionDataset(
        MongoDbAtlasCollectionDataset.fromMap(map),
      ),
    'MongoDbCollection' => DatasetArgsPropertiesUnionAsMongoDbCollectionDataset(
      MongoDbCollectionDataset.fromMap(map),
    ),
    'MongoDbV2Collection' =>
      DatasetArgsPropertiesUnionAsMongoDbV2CollectionDataset(
        MongoDbV2CollectionDataset.fromMap(map),
      ),
    'MySqlTable' => DatasetArgsPropertiesUnionAsMySqlTableDataset(
      MySqlTableDataset.fromMap(map),
    ),
    'NetezzaTable' => DatasetArgsPropertiesUnionAsNetezzaTableDataset(
      NetezzaTableDataset.fromMap(map),
    ),
    'ODataResource' => DatasetArgsPropertiesUnionAsODataResourceDataset(
      ODataResourceDataset.fromMap(map),
    ),
    'OdbcTable' => DatasetArgsPropertiesUnionAsOdbcTableDataset(
      OdbcTableDataset.fromMap(map),
    ),
    'Office365Table' => DatasetArgsPropertiesUnionAsOffice365Dataset(
      Office365Dataset.fromMap(map),
    ),
    'OracleServiceCloudObject' =>
      DatasetArgsPropertiesUnionAsOracleServiceCloudObjectDataset(
        OracleServiceCloudObjectDataset.fromMap(map),
      ),
    'OracleTable' => DatasetArgsPropertiesUnionAsOracleTableDataset(
      OracleTableDataset.fromMap(map),
    ),
    'Orc' => DatasetArgsPropertiesUnionAsOrcDataset(OrcDataset.fromMap(map)),
    'Parquet' => DatasetArgsPropertiesUnionAsParquetDataset(
      ParquetDataset.fromMap(map),
    ),
    'PaypalObject' => DatasetArgsPropertiesUnionAsPaypalObjectDataset(
      PaypalObjectDataset.fromMap(map),
    ),
    'PhoenixObject' => DatasetArgsPropertiesUnionAsPhoenixObjectDataset(
      PhoenixObjectDataset.fromMap(map),
    ),
    'PostgreSqlTable' => DatasetArgsPropertiesUnionAsPostgreSqlTableDataset(
      PostgreSqlTableDataset.fromMap(map),
    ),
    'PostgreSqlV2Table' => DatasetArgsPropertiesUnionAsPostgreSqlV2TableDataset(
      PostgreSqlV2TableDataset.fromMap(map),
    ),
    'PrestoObject' => DatasetArgsPropertiesUnionAsPrestoObjectDataset(
      PrestoObjectDataset.fromMap(map),
    ),
    'QuickBooksObject' => DatasetArgsPropertiesUnionAsQuickBooksObjectDataset(
      QuickBooksObjectDataset.fromMap(map),
    ),
    'RelationalTable' => DatasetArgsPropertiesUnionAsRelationalTableDataset(
      RelationalTableDataset.fromMap(map),
    ),
    'ResponsysObject' => DatasetArgsPropertiesUnionAsResponsysObjectDataset(
      ResponsysObjectDataset.fromMap(map),
    ),
    'RestResource' => DatasetArgsPropertiesUnionAsRestResourceDataset(
      RestResourceDataset.fromMap(map),
    ),
    'SalesforceMarketingCloudObject' =>
      DatasetArgsPropertiesUnionAsSalesforceMarketingCloudObjectDataset(
        SalesforceMarketingCloudObjectDataset.fromMap(map),
      ),
    'SalesforceObject' => DatasetArgsPropertiesUnionAsSalesforceObjectDataset(
      SalesforceObjectDataset.fromMap(map),
    ),
    'SalesforceServiceCloudObject' =>
      DatasetArgsPropertiesUnionAsSalesforceServiceCloudObjectDataset(
        SalesforceServiceCloudObjectDataset.fromMap(map),
      ),
    'SalesforceServiceCloudV2Object' =>
      DatasetArgsPropertiesUnionAsSalesforceServiceCloudV2ObjectDataset(
        SalesforceServiceCloudV2ObjectDataset.fromMap(map),
      ),
    'SalesforceV2Object' =>
      DatasetArgsPropertiesUnionAsSalesforceV2ObjectDataset(
        SalesforceV2ObjectDataset.fromMap(map),
      ),
    'SapBwCube' => DatasetArgsPropertiesUnionAsSapBwCubeDataset(
      SapBwCubeDataset.fromMap(map),
    ),
    'SapCloudForCustomerResource' =>
      DatasetArgsPropertiesUnionAsSapCloudForCustomerResourceDataset(
        SapCloudForCustomerResourceDataset.fromMap(map),
      ),
    'SapEccResource' => DatasetArgsPropertiesUnionAsSapEccResourceDataset(
      SapEccResourceDataset.fromMap(map),
    ),
    'SapHanaTable' => DatasetArgsPropertiesUnionAsSapHanaTableDataset(
      SapHanaTableDataset.fromMap(map),
    ),
    'SapOdpResource' => DatasetArgsPropertiesUnionAsSapOdpResourceDataset(
      SapOdpResourceDataset.fromMap(map),
    ),
    'SapOpenHubTable' => DatasetArgsPropertiesUnionAsSapOpenHubTableDataset(
      SapOpenHubTableDataset.fromMap(map),
    ),
    'SapTableResource' => DatasetArgsPropertiesUnionAsSapTableResourceDataset(
      SapTableResourceDataset.fromMap(map),
    ),
    'ServiceNowObject' => DatasetArgsPropertiesUnionAsServiceNowObjectDataset(
      ServiceNowObjectDataset.fromMap(map),
    ),
    'ServiceNowV2Object' =>
      DatasetArgsPropertiesUnionAsServiceNowV2ObjectDataset(
        ServiceNowV2ObjectDataset.fromMap(map),
      ),
    'SharePointOnlineListResource' =>
      DatasetArgsPropertiesUnionAsSharePointOnlineListResourceDataset(
        SharePointOnlineListResourceDataset.fromMap(map),
      ),
    'ShopifyObject' => DatasetArgsPropertiesUnionAsShopifyObjectDataset(
      ShopifyObjectDataset.fromMap(map),
    ),
    'SnowflakeTable' => DatasetArgsPropertiesUnionAsSnowflakeDataset(
      SnowflakeDataset.fromMap(map),
    ),
    'SnowflakeV2Table' => DatasetArgsPropertiesUnionAsSnowflakeV2Dataset(
      SnowflakeV2Dataset.fromMap(map),
    ),
    'SparkObject' => DatasetArgsPropertiesUnionAsSparkObjectDataset(
      SparkObjectDataset.fromMap(map),
    ),
    'SqlServerTable' => DatasetArgsPropertiesUnionAsSqlServerTableDataset(
      SqlServerTableDataset.fromMap(map),
    ),
    'SquareObject' => DatasetArgsPropertiesUnionAsSquareObjectDataset(
      SquareObjectDataset.fromMap(map),
    ),
    'SybaseTable' => DatasetArgsPropertiesUnionAsSybaseTableDataset(
      SybaseTableDataset.fromMap(map),
    ),
    'TeradataTable' => DatasetArgsPropertiesUnionAsTeradataTableDataset(
      TeradataTableDataset.fromMap(map),
    ),
    'VerticaTable' => DatasetArgsPropertiesUnionAsVerticaTableDataset(
      VerticaTableDataset.fromMap(map),
    ),
    'WarehouseTable' => DatasetArgsPropertiesUnionAsWarehouseTableDataset(
      WarehouseTableDataset.fromMap(map),
    ),
    'WebTable' => DatasetArgsPropertiesUnionAsWebTableDataset(
      WebTableDataset.fromMap(map),
    ),
    'XeroObject' => DatasetArgsPropertiesUnionAsXeroObjectDataset(
      XeroObjectDataset.fromMap(map),
    ),
    'Xml' => DatasetArgsPropertiesUnionAsXmlDataset(XmlDataset.fromMap(map)),
    'ZohoObject' => DatasetArgsPropertiesUnionAsZohoObjectDataset(
      ZohoObjectDataset.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown DatasetArgsPropertiesUnion discriminator',
    ),
  };
}

final class const DatasetArgsPropertiesUnionAsAmazonMWSObjectDataset(
  final AmazonMWSObjectDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AmazonMWSObject', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsAmazonRdsForOracleTableDataset(
  final AmazonRdsForOracleTableDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonRdsForOracleTable',
    ...value.toMap(),
  };
}

final class const DatasetArgsPropertiesUnionAsAmazonRdsForSqlServerTableDataset(
  final AmazonRdsForSqlServerTableDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonRdsForSqlServerTable',
    ...value.toMap(),
  };
}

final class const DatasetArgsPropertiesUnionAsAmazonRedshiftTableDataset(
  final AmazonRedshiftTableDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonRedshiftTable',
    ...value.toMap(),
  };
}

final class const DatasetArgsPropertiesUnionAsAmazonS3Dataset(
  final AmazonS3Dataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AmazonS3Object', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsAvroDataset(
  final AvroDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Avro', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsAzureBlobDataset(
  final AzureBlobDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureBlob', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsAzureBlobFSDataset(
  final AzureBlobFSDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureBlobFSFile', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsAzureDataExplorerTableDataset(
  final AzureDataExplorerTableDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataExplorerTable',
    ...value.toMap(),
  };
}

final class const DatasetArgsPropertiesUnionAsAzureDataLakeStoreDataset(
  final AzureDataLakeStoreDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataLakeStoreFile',
    ...value.toMap(),
  };
}

final class const DatasetArgsPropertiesUnionAsAzureDatabricksDeltaLakeDataset(
  final AzureDatabricksDeltaLakeDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDatabricksDeltaLakeDataset',
    ...value.toMap(),
  };
}

final class const DatasetArgsPropertiesUnionAsAzureMariaDBTableDataset(
  final AzureMariaDBTableDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureMariaDBTable',
    ...value.toMap(),
  };
}

final class const DatasetArgsPropertiesUnionAsAzureMySqlTableDataset(
  final AzureMySqlTableDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureMySqlTable', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsAzurePostgreSqlTableDataset(
  final AzurePostgreSqlTableDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzurePostgreSqlTable',
    ...value.toMap(),
  };
}

final class const DatasetArgsPropertiesUnionAsAzureSearchIndexDataset(
  final AzureSearchIndexDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureSearchIndex',
    ...value.toMap(),
  };
}

final class const DatasetArgsPropertiesUnionAsAzureSqlDWTableDataset(
  final AzureSqlDWTableDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureSqlDWTable', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsAzureSqlMITableDataset(
  final AzureSqlMITableDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureSqlMITable', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsAzureSqlTableDataset(
  final AzureSqlTableDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureSqlTable', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsAzureTableDataset(
  final AzureTableDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureTable', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsBinaryDataset(
  final BinaryDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Binary', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsCassandraTableDataset(
  final CassandraTableDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'CassandraTable', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsCommonDataServiceForAppsEntityDataset(
  final CommonDataServiceForAppsEntityDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'CommonDataServiceForAppsEntity',
    ...value.toMap(),
  };
}

final class const DatasetArgsPropertiesUnionAsConcurObjectDataset(
  final ConcurObjectDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ConcurObject', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsCosmosDbMongoDbApiCollectionDataset(
  final CosmosDbMongoDbApiCollectionDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'CosmosDbMongoDbApiCollection',
    ...value.toMap(),
  };
}

final class const DatasetArgsPropertiesUnionAsCosmosDbSqlApiCollectionDataset(
  final CosmosDbSqlApiCollectionDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'CosmosDbSqlApiCollection',
    ...value.toMap(),
  };
}

final class const DatasetArgsPropertiesUnionAsCouchbaseTableDataset(
  final CouchbaseTableDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'CouchbaseTable', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsCustomDataset(
  final CustomDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'CustomDataset', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsDb2TableDataset(
  final Db2TableDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Db2Table', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsDelimitedTextDataset(
  final DelimitedTextDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'DelimitedText', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsDocumentDbCollectionDataset(
  final DocumentDbCollectionDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DocumentDbCollection',
    ...value.toMap(),
  };
}

final class const DatasetArgsPropertiesUnionAsDrillTableDataset(
  final DrillTableDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'DrillTable', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsDynamicsAXResourceDataset(
  final DynamicsAXResourceDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DynamicsAXResource',
    ...value.toMap(),
  };
}

final class const DatasetArgsPropertiesUnionAsDynamicsCrmEntityDataset(
  final DynamicsCrmEntityDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DynamicsCrmEntity',
    ...value.toMap(),
  };
}

final class const DatasetArgsPropertiesUnionAsDynamicsEntityDataset(
  final DynamicsEntityDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'DynamicsEntity', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsEloquaObjectDataset(
  final EloquaObjectDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'EloquaObject', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsExcelDataset(
  final ExcelDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Excel', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsFileShareDataset(
  final FileShareDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'FileShare', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsGoogleAdWordsObjectDataset(
  final GoogleAdWordsObjectDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GoogleAdWordsObject',
    ...value.toMap(),
  };
}

final class const DatasetArgsPropertiesUnionAsGoogleBigQueryObjectDataset(
  final GoogleBigQueryObjectDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GoogleBigQueryObject',
    ...value.toMap(),
  };
}

final class const DatasetArgsPropertiesUnionAsGoogleBigQueryV2ObjectDataset(
  final GoogleBigQueryV2ObjectDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GoogleBigQueryV2Object',
    ...value.toMap(),
  };
}

final class const DatasetArgsPropertiesUnionAsGreenplumTableDataset(
  final GreenplumTableDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'GreenplumTable', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsHBaseObjectDataset(
  final HBaseObjectDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HBaseObject', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsHiveObjectDataset(
  final HiveObjectDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HiveObject', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsHttpDataset(
  final HttpDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HttpFile', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsHubspotObjectDataset(
  final HubspotObjectDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HubspotObject', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsIcebergDataset(
  final IcebergDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Iceberg', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsImpalaObjectDataset(
  final ImpalaObjectDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ImpalaObject', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsInformixTableDataset(
  final InformixTableDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'InformixTable', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsJiraObjectDataset(
  final JiraObjectDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'JiraObject', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsJsonDataset(
  final JsonDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Json', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsLakeHouseTableDataset(
  final LakeHouseTableDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'LakehouseTable', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsMagentoObjectDataset(
  final MagentoObjectDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MagentoObject', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsMariaDBTableDataset(
  final MariaDBTableDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MariaDBTable', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsMarketoObjectDataset(
  final MarketoObjectDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MarketoObject', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsMicrosoftAccessTableDataset(
  final MicrosoftAccessTableDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'MicrosoftAccessTable',
    ...value.toMap(),
  };
}

final class const DatasetArgsPropertiesUnionAsMongoDbAtlasCollectionDataset(
  final MongoDbAtlasCollectionDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'MongoDbAtlasCollection',
    ...value.toMap(),
  };
}

final class const DatasetArgsPropertiesUnionAsMongoDbCollectionDataset(
  final MongoDbCollectionDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'MongoDbCollection',
    ...value.toMap(),
  };
}

final class const DatasetArgsPropertiesUnionAsMongoDbV2CollectionDataset(
  final MongoDbV2CollectionDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'MongoDbV2Collection',
    ...value.toMap(),
  };
}

final class const DatasetArgsPropertiesUnionAsMySqlTableDataset(
  final MySqlTableDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MySqlTable', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsNetezzaTableDataset(
  final NetezzaTableDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'NetezzaTable', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsODataResourceDataset(
  final ODataResourceDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ODataResource', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsOdbcTableDataset(
  final OdbcTableDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'OdbcTable', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsOffice365Dataset(
  final Office365Dataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Office365Table', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsOracleServiceCloudObjectDataset(
  final OracleServiceCloudObjectDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'OracleServiceCloudObject',
    ...value.toMap(),
  };
}

final class const DatasetArgsPropertiesUnionAsOracleTableDataset(
  final OracleTableDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'OracleTable', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsOrcDataset(final OrcDataset value)
    extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Orc', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsParquetDataset(
  final ParquetDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Parquet', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsPaypalObjectDataset(
  final PaypalObjectDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'PaypalObject', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsPhoenixObjectDataset(
  final PhoenixObjectDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'PhoenixObject', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsPostgreSqlTableDataset(
  final PostgreSqlTableDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'PostgreSqlTable', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsPostgreSqlV2TableDataset(
  final PostgreSqlV2TableDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'PostgreSqlV2Table',
    ...value.toMap(),
  };
}

final class const DatasetArgsPropertiesUnionAsPrestoObjectDataset(
  final PrestoObjectDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'PrestoObject', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsQuickBooksObjectDataset(
  final QuickBooksObjectDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'QuickBooksObject',
    ...value.toMap(),
  };
}

final class const DatasetArgsPropertiesUnionAsRelationalTableDataset(
  final RelationalTableDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'RelationalTable', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsResponsysObjectDataset(
  final ResponsysObjectDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ResponsysObject', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsRestResourceDataset(
  final RestResourceDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'RestResource', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsSalesforceMarketingCloudObjectDataset(
  final SalesforceMarketingCloudObjectDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SalesforceMarketingCloudObject',
    ...value.toMap(),
  };
}

final class const DatasetArgsPropertiesUnionAsSalesforceObjectDataset(
  final SalesforceObjectDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SalesforceObject',
    ...value.toMap(),
  };
}

final class const DatasetArgsPropertiesUnionAsSalesforceServiceCloudObjectDataset(
  final SalesforceServiceCloudObjectDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SalesforceServiceCloudObject',
    ...value.toMap(),
  };
}

final class const DatasetArgsPropertiesUnionAsSalesforceServiceCloudV2ObjectDataset(
  final SalesforceServiceCloudV2ObjectDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SalesforceServiceCloudV2Object',
    ...value.toMap(),
  };
}

final class const DatasetArgsPropertiesUnionAsSalesforceV2ObjectDataset(
  final SalesforceV2ObjectDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SalesforceV2Object',
    ...value.toMap(),
  };
}

final class const DatasetArgsPropertiesUnionAsSapBwCubeDataset(
  final SapBwCubeDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SapBwCube', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsSapCloudForCustomerResourceDataset(
  final SapCloudForCustomerResourceDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SapCloudForCustomerResource',
    ...value.toMap(),
  };
}

final class const DatasetArgsPropertiesUnionAsSapEccResourceDataset(
  final SapEccResourceDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SapEccResource', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsSapHanaTableDataset(
  final SapHanaTableDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SapHanaTable', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsSapOdpResourceDataset(
  final SapOdpResourceDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SapOdpResource', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsSapOpenHubTableDataset(
  final SapOpenHubTableDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SapOpenHubTable', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsSapTableResourceDataset(
  final SapTableResourceDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SapTableResource',
    ...value.toMap(),
  };
}

final class const DatasetArgsPropertiesUnionAsServiceNowObjectDataset(
  final ServiceNowObjectDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ServiceNowObject',
    ...value.toMap(),
  };
}

final class const DatasetArgsPropertiesUnionAsServiceNowV2ObjectDataset(
  final ServiceNowV2ObjectDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ServiceNowV2Object',
    ...value.toMap(),
  };
}

final class const DatasetArgsPropertiesUnionAsSharePointOnlineListResourceDataset(
  final SharePointOnlineListResourceDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SharePointOnlineListResource',
    ...value.toMap(),
  };
}

final class const DatasetArgsPropertiesUnionAsShopifyObjectDataset(
  final ShopifyObjectDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ShopifyObject', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsSnowflakeDataset(
  final SnowflakeDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SnowflakeTable', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsSnowflakeV2Dataset(
  final SnowflakeV2Dataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SnowflakeV2Table',
    ...value.toMap(),
  };
}

final class const DatasetArgsPropertiesUnionAsSparkObjectDataset(
  final SparkObjectDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SparkObject', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsSqlServerTableDataset(
  final SqlServerTableDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SqlServerTable', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsSquareObjectDataset(
  final SquareObjectDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SquareObject', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsSybaseTableDataset(
  final SybaseTableDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SybaseTable', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsTeradataTableDataset(
  final TeradataTableDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'TeradataTable', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsVerticaTableDataset(
  final VerticaTableDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'VerticaTable', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsWarehouseTableDataset(
  final WarehouseTableDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'WarehouseTable', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsWebTableDataset(
  final WebTableDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'WebTable', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsXeroObjectDataset(
  final XeroObjectDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'XeroObject', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsXmlDataset(final XmlDataset value)
    extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Xml', ...value.toMap()};
}

final class const DatasetArgsPropertiesUnionAsZohoObjectDataset(
  final ZohoObjectDataset value,
) extends DatasetArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ZohoObject', ...value.toMap()};
}
