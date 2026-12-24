// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'goldengate_connection_properties_amazon_kinesis_connection_properties.dart';
import 'goldengate_connection_properties_amazon_redshift_connection_properties.dart';
import 'goldengate_connection_properties_amazon_s3_connection_properties.dart';
import 'goldengate_connection_properties_azure_data_lake_storage_connection_properties.dart';
import 'goldengate_connection_properties_azure_synapse_analytics_connection_properties.dart';
import 'goldengate_connection_properties_databricks_connection_properties.dart';
import 'goldengate_connection_properties_db2_connection_properties.dart';
import 'goldengate_connection_properties_elasticsearch_connection_properties.dart';
import 'goldengate_connection_properties_generic_connection_properties.dart';
import 'goldengate_connection_properties_goldengate_connection_properties.dart';
import 'goldengate_connection_properties_google_big_query_connection_properties.dart';
import 'goldengate_connection_properties_google_cloud_storage_connection_properties.dart';
import 'goldengate_connection_properties_google_pubsub_connection_properties.dart';
import 'goldengate_connection_properties_hdfs_connection_properties.dart';
import 'goldengate_connection_properties_iceberg_connection_properties.dart';
import 'goldengate_connection_properties_java_message_service_connection_properties.dart';
import 'goldengate_connection_properties_kafka_connection_properties.dart';
import 'goldengate_connection_properties_kafka_schema_registry_connection_properties.dart';
import 'goldengate_connection_properties_microsoft_fabric_connection_properties.dart';
import 'goldengate_connection_properties_microsoft_sqlserver_connection_properties.dart';
import 'goldengate_connection_properties_mongodb_connection_properties.dart';
import 'goldengate_connection_properties_mysql_connection_properties.dart';
import 'goldengate_connection_properties_oci_object_storage_connection_properties.dart';
import 'goldengate_connection_properties_oracle_ai_data_platform_connection_properties.dart';
import 'goldengate_connection_properties_oracle_connection_properties.dart';
import 'goldengate_connection_properties_oracle_nosql_connection_properties.dart';
import 'goldengate_connection_properties_postgresql_connection_properties.dart';
import 'goldengate_connection_properties_redis_connection_properties.dart';
import 'goldengate_connection_properties_snowflake_connection_properties.dart';

class const GoldengateConnectionProperties({
  /// The properties of GoldengateAmazonKinesisConnection.
  /// Structure is documented below.
  final pulumi.Input<
    GoldengateConnectionPropertiesAmazonKinesisConnectionProperties?
  >?
  amazonKinesisConnectionProperties,

  /// The properties of GoldengateAmazonRedshiftConnection.
  /// Structure is documented below.
  final pulumi.Input<
    GoldengateConnectionPropertiesAmazonRedshiftConnectionProperties?
  >?
  amazonRedshiftConnectionProperties,

  /// The properties of GoldengateAmazonS3Connection.
  /// Structure is documented below.
  final pulumi.Input<
    GoldengateConnectionPropertiesAmazonS3ConnectionProperties?
  >?
  amazonS3ConnectionProperties,

  /// The properties of GoldengateAzureDataLakeStorageConnection.
  /// Structure is documented below.
  final pulumi.Input<
    GoldengateConnectionPropertiesAzureDataLakeStorageConnectionProperties?
  >?
  azureDataLakeStorageConnectionProperties,

  /// The properties of GoldengateAzureSynapseAnalyticsConnection.
  /// Structure is documented below.
  final pulumi.Input<
    GoldengateConnectionPropertiesAzureSynapseAnalyticsConnectionProperties?
  >?
  azureSynapseAnalyticsConnectionProperties,

  /// The connection type.
  /// Possible values:
  /// GOLDENGATE
  /// KAFKA
  /// KAFKA_SCHEMA_REGISTRY
  /// MYSQL
  /// JAVA_MESSAGE_SERVICE
  /// MICROSOFT_SQLSERVER
  /// OCI_OBJECT_STORAGE
  /// ORACLE
  /// AZURE_DATA_LAKE_STORAGE
  /// POSTGRESQL
  /// AZURE_SYNAPSE_ANALYTICS
  /// SNOWFLAKE
  /// AMAZON_S3
  /// HDFS
  /// ORACLE_AI_DATA_PLATFORM
  /// ORACLE_NOSQL
  /// MONGODB
  /// AMAZON_KINESIS
  /// AMAZON_REDSHIFT
  /// DB2
  /// REDIS
  /// ELASTICSEARCH
  /// GENERIC
  /// GOOGLE_CLOUD_STORAGE
  /// GOOGLE_BIGQUERY
  /// DATABRICKS
  /// GOOGLE_PUBSUB
  /// MICROSOFT_FABRIC
  /// ICEBERG
  required final pulumi.Input<String> connectionType,

  /// The properties of GoldengateDatabricksConnection.
  /// Structure is documented below.
  final pulumi.Input<
    GoldengateConnectionPropertiesDatabricksConnectionProperties?
  >?
  databricksConnectionProperties,

  /// The properties of GoldengateDb2Connection.
  /// Structure is documented below.
  final pulumi.Input<GoldengateConnectionPropertiesDb2ConnectionProperties?>?
  db2ConnectionProperties,

  /// Metadata about this specific object.
  final pulumi.Input<String?>? description,

  /// An object's Display Name.
  required final pulumi.Input<String> displayName,

  /// The properties of GoldengateElasticsearchConnection.
  /// Structure is documented below.
  final pulumi.Input<
    GoldengateConnectionPropertiesElasticsearchConnectionProperties?
  >?
  elasticsearchConnectionProperties,

  /// The properties of GoldengateGenericConnectionProperties.
  /// Structure is documented below.
  final pulumi.Input<
    GoldengateConnectionPropertiesGenericConnectionProperties?
  >?
  genericConnectionProperties,

  /// The properties of GoldengateGoldengateConnectionProperties.
  /// Structure is documented below.
  final pulumi.Input<
    GoldengateConnectionPropertiesGoldengateConnectionProperties?
  >?
  goldengateConnectionProperties,

  /// The properties of GoldengateGoogleBigQueryConnectionProperties.
  /// Structure is documented below.
  final pulumi.Input<
    GoldengateConnectionPropertiesGoogleBigQueryConnectionProperties?
  >?
  googleBigQueryConnectionProperties,

  /// The properties of GoldengateGoogleCloudStorageConnectionProperties.
  /// Structure is documented below.
  final pulumi.Input<
    GoldengateConnectionPropertiesGoogleCloudStorageConnectionProperties?
  >?
  googleCloudStorageConnectionProperties,

  /// The properties of GoldengateGooglePubsubConnection.
  /// Structure is documented below.
  final pulumi.Input<
    GoldengateConnectionPropertiesGooglePubsubConnectionProperties?
  >?
  googlePubsubConnectionProperties,

  /// The properties of GoldengateHdfsConnection.
  /// Structure is documented below.
  final pulumi.Input<GoldengateConnectionPropertiesHdfsConnectionProperties?>?
  hdfsConnectionProperties,

  /// The properties of GoldengateIcebergConnection.
  /// Structure is documented below.
  final pulumi.Input<
    GoldengateConnectionPropertiesIcebergConnectionProperties?
  >?
  icebergConnectionProperties,

  /// (Output)
  /// The Ingress IPs of the GoldengateConnection.
  final pulumi.Input<List<String>?>? ingressIpAddresses,

  /// The properties of GoldengateJavaMessageServiceConnection.
  /// Structure is documented below.
  final pulumi.Input<
    GoldengateConnectionPropertiesJavaMessageServiceConnectionProperties?
  >?
  javaMessageServiceConnectionProperties,

  /// The properties of GoldengateKafkaConnection.
  /// Structure is documented below.
  final pulumi.Input<GoldengateConnectionPropertiesKafkaConnectionProperties?>?
  kafkaConnectionProperties,

  /// The properties of GoldengateKafkaSchemaRegistryConnection.
  /// Structure is documented below.
  final pulumi.Input<
    GoldengateConnectionPropertiesKafkaSchemaRegistryConnectionProperties?
  >?
  kafkaSchemaRegistryConnectionProperties,

  /// (Output)
  /// Describes the object's current state in detail. For example, it can be
  /// used to provide actionable information for a resource in a Failed state.
  final pulumi.Input<String?>? lifecycleDetails,

  /// (Output)
  /// The lifecycle state of the connection.
  /// Possible values:
  /// CREATING
  /// ACTIVE
  /// UPDATING
  /// DELETING
  /// DELETED
  /// FAILED
  final pulumi.Input<String?>? lifecycleState,

  /// The properties of GoldengateMicrosoftFabricConnection.
  /// Structure is documented below.
  final pulumi.Input<
    GoldengateConnectionPropertiesMicrosoftFabricConnectionProperties?
  >?
  microsoftFabricConnectionProperties,

  /// The properties of GoldengateMicrosoftSqlserverConnection.
  /// Structure is documented below.
  final pulumi.Input<
    GoldengateConnectionPropertiesMicrosoftSqlserverConnectionProperties?
  >?
  microsoftSqlserverConnectionProperties,

  /// The properties of GoldengateMongodbConnection.
  /// Structure is documented below.
  final pulumi.Input<
    GoldengateConnectionPropertiesMongodbConnectionProperties?
  >?
  mongodbConnectionProperties,

  /// Properties of GoldengateMysqlConnection.
  /// Structure is documented below.
  final pulumi.Input<GoldengateConnectionPropertiesMysqlConnectionProperties?>?
  mysqlConnectionProperties,

  /// The properties of GoldengateOciObjectStorageConnection.
  /// Structure is documented below.
  final pulumi.Input<
    GoldengateConnectionPropertiesOciObjectStorageConnectionProperties?
  >?
  ociObjectStorageConnectionProperties,

  /// (Output)
  /// The [OCID] of the connection being
  /// referenced.
  final pulumi.Input<String?>? ocid,

  /// The properties of GoldengateOracleAIDataPlatformConnection.
  /// Structure is documented below.
  final pulumi.Input<
    GoldengateConnectionPropertiesOracleAiDataPlatformConnectionProperties?
  >?
  oracleAiDataPlatformConnectionProperties,

  /// The properties of Goldengate Oracle Database Connection.
  /// Structure is documented below.
  final pulumi.Input<GoldengateConnectionPropertiesOracleConnectionProperties?>?
  oracleConnectionProperties,

  /// The properties of GoldengateOracleNosqlConnection.
  /// Structure is documented below.
  final pulumi.Input<
    GoldengateConnectionPropertiesOracleNosqlConnectionProperties?
  >?
  oracleNosqlConnectionProperties,

  /// The properties of GoldengatePostgresqlConnection.
  /// Structure is documented below.
  final pulumi.Input<
    GoldengateConnectionPropertiesPostgresqlConnectionProperties?
  >?
  postgresqlConnectionProperties,

  /// The properties of GoldengateRedisConnection.
  /// Structure is documented below.
  final pulumi.Input<GoldengateConnectionPropertiesRedisConnectionProperties?>?
  redisConnectionProperties,

  /// The routing method for the GoldengateConnection.
  /// Possible values:
  /// SHARED_DEPLOYMENT_ENDPOINT
  /// DEDICATED_ENDPOINT
  final pulumi.Input<String?>? routingMethod,

  /// The properties of GoldengateSnowflakeConnection.
  /// Structure is documented below.
  final pulumi.Input<
    GoldengateConnectionPropertiesSnowflakeConnectionProperties?
  >?
  snowflakeConnectionProperties,

  /// (Output)
  /// The time the resource was last updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amazonKinesisConnectionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            GoldengateConnectionPropertiesAmazonKinesisConnectionProperties,
            Map<String, dynamic>
          >(amazonKinesisConnectionProperties, (value) => value.toMap()),
      'amazonRedshiftConnectionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            GoldengateConnectionPropertiesAmazonRedshiftConnectionProperties,
            Map<String, dynamic>
          >(amazonRedshiftConnectionProperties, (value) => value.toMap()),
      'amazonS3ConnectionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            GoldengateConnectionPropertiesAmazonS3ConnectionProperties,
            Map<String, dynamic>
          >(amazonS3ConnectionProperties, (value) => value.toMap()),
      'azureDataLakeStorageConnectionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            GoldengateConnectionPropertiesAzureDataLakeStorageConnectionProperties,
            Map<String, dynamic>
          >(azureDataLakeStorageConnectionProperties, (value) => value.toMap()),
      'azureSynapseAnalyticsConnectionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            GoldengateConnectionPropertiesAzureSynapseAnalyticsConnectionProperties,
            Map<String, dynamic>
          >(
            azureSynapseAnalyticsConnectionProperties,
            (value) => value.toMap(),
          ),
      'connectionType': connectionType,
      'databricksConnectionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            GoldengateConnectionPropertiesDatabricksConnectionProperties,
            Map<String, dynamic>
          >(databricksConnectionProperties, (value) => value.toMap()),
      'db2ConnectionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            GoldengateConnectionPropertiesDb2ConnectionProperties,
            Map<String, dynamic>
          >(db2ConnectionProperties, (value) => value.toMap()),
      'description': ?description,
      'displayName': displayName,
      'elasticsearchConnectionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            GoldengateConnectionPropertiesElasticsearchConnectionProperties,
            Map<String, dynamic>
          >(elasticsearchConnectionProperties, (value) => value.toMap()),
      'genericConnectionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            GoldengateConnectionPropertiesGenericConnectionProperties,
            Map<String, dynamic>
          >(genericConnectionProperties, (value) => value.toMap()),
      'goldengateConnectionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            GoldengateConnectionPropertiesGoldengateConnectionProperties,
            Map<String, dynamic>
          >(goldengateConnectionProperties, (value) => value.toMap()),
      'googleBigQueryConnectionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            GoldengateConnectionPropertiesGoogleBigQueryConnectionProperties,
            Map<String, dynamic>
          >(googleBigQueryConnectionProperties, (value) => value.toMap()),
      'googleCloudStorageConnectionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            GoldengateConnectionPropertiesGoogleCloudStorageConnectionProperties,
            Map<String, dynamic>
          >(googleCloudStorageConnectionProperties, (value) => value.toMap()),
      'googlePubsubConnectionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            GoldengateConnectionPropertiesGooglePubsubConnectionProperties,
            Map<String, dynamic>
          >(googlePubsubConnectionProperties, (value) => value.toMap()),
      'hdfsConnectionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            GoldengateConnectionPropertiesHdfsConnectionProperties,
            Map<String, dynamic>
          >(hdfsConnectionProperties, (value) => value.toMap()),
      'icebergConnectionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            GoldengateConnectionPropertiesIcebergConnectionProperties,
            Map<String, dynamic>
          >(icebergConnectionProperties, (value) => value.toMap()),
      'ingressIpAddresses': ?ingressIpAddresses,
      'javaMessageServiceConnectionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            GoldengateConnectionPropertiesJavaMessageServiceConnectionProperties,
            Map<String, dynamic>
          >(javaMessageServiceConnectionProperties, (value) => value.toMap()),
      'kafkaConnectionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            GoldengateConnectionPropertiesKafkaConnectionProperties,
            Map<String, dynamic>
          >(kafkaConnectionProperties, (value) => value.toMap()),
      'kafkaSchemaRegistryConnectionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            GoldengateConnectionPropertiesKafkaSchemaRegistryConnectionProperties,
            Map<String, dynamic>
          >(kafkaSchemaRegistryConnectionProperties, (value) => value.toMap()),
      'lifecycleDetails': ?lifecycleDetails,
      'lifecycleState': ?lifecycleState,
      'microsoftFabricConnectionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            GoldengateConnectionPropertiesMicrosoftFabricConnectionProperties,
            Map<String, dynamic>
          >(microsoftFabricConnectionProperties, (value) => value.toMap()),
      'microsoftSqlserverConnectionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            GoldengateConnectionPropertiesMicrosoftSqlserverConnectionProperties,
            Map<String, dynamic>
          >(microsoftSqlserverConnectionProperties, (value) => value.toMap()),
      'mongodbConnectionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            GoldengateConnectionPropertiesMongodbConnectionProperties,
            Map<String, dynamic>
          >(mongodbConnectionProperties, (value) => value.toMap()),
      'mysqlConnectionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            GoldengateConnectionPropertiesMysqlConnectionProperties,
            Map<String, dynamic>
          >(mysqlConnectionProperties, (value) => value.toMap()),
      'ociObjectStorageConnectionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            GoldengateConnectionPropertiesOciObjectStorageConnectionProperties,
            Map<String, dynamic>
          >(ociObjectStorageConnectionProperties, (value) => value.toMap()),
      'ocid': ?ocid,
      'oracleAiDataPlatformConnectionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            GoldengateConnectionPropertiesOracleAiDataPlatformConnectionProperties,
            Map<String, dynamic>
          >(oracleAiDataPlatformConnectionProperties, (value) => value.toMap()),
      'oracleConnectionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            GoldengateConnectionPropertiesOracleConnectionProperties,
            Map<String, dynamic>
          >(oracleConnectionProperties, (value) => value.toMap()),
      'oracleNosqlConnectionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            GoldengateConnectionPropertiesOracleNosqlConnectionProperties,
            Map<String, dynamic>
          >(oracleNosqlConnectionProperties, (value) => value.toMap()),
      'postgresqlConnectionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            GoldengateConnectionPropertiesPostgresqlConnectionProperties,
            Map<String, dynamic>
          >(postgresqlConnectionProperties, (value) => value.toMap()),
      'redisConnectionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            GoldengateConnectionPropertiesRedisConnectionProperties,
            Map<String, dynamic>
          >(redisConnectionProperties, (value) => value.toMap()),
      'routingMethod': ?routingMethod,
      'snowflakeConnectionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            GoldengateConnectionPropertiesSnowflakeConnectionProperties,
            Map<String, dynamic>
          >(snowflakeConnectionProperties, (value) => value.toMap()),
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amazonKinesisConnectionProperties: pulumi.decodeOptionalObjectInput(
        map['amazonKinesisConnectionProperties'],
        GoldengateConnectionPropertiesAmazonKinesisConnectionProperties.fromMap,
      ),
      amazonRedshiftConnectionProperties: pulumi.decodeOptionalObjectInput(
        map['amazonRedshiftConnectionProperties'],
        GoldengateConnectionPropertiesAmazonRedshiftConnectionProperties
            .fromMap,
      ),
      amazonS3ConnectionProperties: pulumi.decodeOptionalObjectInput(
        map['amazonS3ConnectionProperties'],
        GoldengateConnectionPropertiesAmazonS3ConnectionProperties.fromMap,
      ),
      azureDataLakeStorageConnectionProperties: pulumi.decodeOptionalObjectInput(
        map['azureDataLakeStorageConnectionProperties'],
        GoldengateConnectionPropertiesAzureDataLakeStorageConnectionProperties
            .fromMap,
      ),
      azureSynapseAnalyticsConnectionProperties: pulumi.decodeOptionalObjectInput(
        map['azureSynapseAnalyticsConnectionProperties'],
        GoldengateConnectionPropertiesAzureSynapseAnalyticsConnectionProperties
            .fromMap,
      ),
      connectionType: pulumi.decodeInput(
        map['connectionType'],
        pulumi.decodeString,
      ),
      databricksConnectionProperties: pulumi.decodeOptionalObjectInput(
        map['databricksConnectionProperties'],
        GoldengateConnectionPropertiesDatabricksConnectionProperties.fromMap,
      ),
      db2ConnectionProperties: pulumi.decodeOptionalObjectInput(
        map['db2ConnectionProperties'],
        GoldengateConnectionPropertiesDb2ConnectionProperties.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      elasticsearchConnectionProperties: pulumi.decodeOptionalObjectInput(
        map['elasticsearchConnectionProperties'],
        GoldengateConnectionPropertiesElasticsearchConnectionProperties.fromMap,
      ),
      genericConnectionProperties: pulumi.decodeOptionalObjectInput(
        map['genericConnectionProperties'],
        GoldengateConnectionPropertiesGenericConnectionProperties.fromMap,
      ),
      goldengateConnectionProperties: pulumi.decodeOptionalObjectInput(
        map['goldengateConnectionProperties'],
        GoldengateConnectionPropertiesGoldengateConnectionProperties.fromMap,
      ),
      googleBigQueryConnectionProperties: pulumi.decodeOptionalObjectInput(
        map['googleBigQueryConnectionProperties'],
        GoldengateConnectionPropertiesGoogleBigQueryConnectionProperties
            .fromMap,
      ),
      googleCloudStorageConnectionProperties: pulumi.decodeOptionalObjectInput(
        map['googleCloudStorageConnectionProperties'],
        GoldengateConnectionPropertiesGoogleCloudStorageConnectionProperties
            .fromMap,
      ),
      googlePubsubConnectionProperties: pulumi.decodeOptionalObjectInput(
        map['googlePubsubConnectionProperties'],
        GoldengateConnectionPropertiesGooglePubsubConnectionProperties.fromMap,
      ),
      hdfsConnectionProperties: pulumi.decodeOptionalObjectInput(
        map['hdfsConnectionProperties'],
        GoldengateConnectionPropertiesHdfsConnectionProperties.fromMap,
      ),
      icebergConnectionProperties: pulumi.decodeOptionalObjectInput(
        map['icebergConnectionProperties'],
        GoldengateConnectionPropertiesIcebergConnectionProperties.fromMap,
      ),
      ingressIpAddresses: pulumi.decodeOptionalInput(
        map['ingressIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      javaMessageServiceConnectionProperties: pulumi.decodeOptionalObjectInput(
        map['javaMessageServiceConnectionProperties'],
        GoldengateConnectionPropertiesJavaMessageServiceConnectionProperties
            .fromMap,
      ),
      kafkaConnectionProperties: pulumi.decodeOptionalObjectInput(
        map['kafkaConnectionProperties'],
        GoldengateConnectionPropertiesKafkaConnectionProperties.fromMap,
      ),
      kafkaSchemaRegistryConnectionProperties: pulumi.decodeOptionalObjectInput(
        map['kafkaSchemaRegistryConnectionProperties'],
        GoldengateConnectionPropertiesKafkaSchemaRegistryConnectionProperties
            .fromMap,
      ),
      lifecycleDetails: pulumi.decodeOptionalInput(
        map['lifecycleDetails'],
        pulumi.decodeString,
      ),
      lifecycleState: pulumi.decodeOptionalInput(
        map['lifecycleState'],
        pulumi.decodeString,
      ),
      microsoftFabricConnectionProperties: pulumi.decodeOptionalObjectInput(
        map['microsoftFabricConnectionProperties'],
        GoldengateConnectionPropertiesMicrosoftFabricConnectionProperties
            .fromMap,
      ),
      microsoftSqlserverConnectionProperties: pulumi.decodeOptionalObjectInput(
        map['microsoftSqlserverConnectionProperties'],
        GoldengateConnectionPropertiesMicrosoftSqlserverConnectionProperties
            .fromMap,
      ),
      mongodbConnectionProperties: pulumi.decodeOptionalObjectInput(
        map['mongodbConnectionProperties'],
        GoldengateConnectionPropertiesMongodbConnectionProperties.fromMap,
      ),
      mysqlConnectionProperties: pulumi.decodeOptionalObjectInput(
        map['mysqlConnectionProperties'],
        GoldengateConnectionPropertiesMysqlConnectionProperties.fromMap,
      ),
      ociObjectStorageConnectionProperties: pulumi.decodeOptionalObjectInput(
        map['ociObjectStorageConnectionProperties'],
        GoldengateConnectionPropertiesOciObjectStorageConnectionProperties
            .fromMap,
      ),
      ocid: pulumi.decodeOptionalInput(map['ocid'], pulumi.decodeString),
      oracleAiDataPlatformConnectionProperties: pulumi.decodeOptionalObjectInput(
        map['oracleAiDataPlatformConnectionProperties'],
        GoldengateConnectionPropertiesOracleAiDataPlatformConnectionProperties
            .fromMap,
      ),
      oracleConnectionProperties: pulumi.decodeOptionalObjectInput(
        map['oracleConnectionProperties'],
        GoldengateConnectionPropertiesOracleConnectionProperties.fromMap,
      ),
      oracleNosqlConnectionProperties: pulumi.decodeOptionalObjectInput(
        map['oracleNosqlConnectionProperties'],
        GoldengateConnectionPropertiesOracleNosqlConnectionProperties.fromMap,
      ),
      postgresqlConnectionProperties: pulumi.decodeOptionalObjectInput(
        map['postgresqlConnectionProperties'],
        GoldengateConnectionPropertiesPostgresqlConnectionProperties.fromMap,
      ),
      redisConnectionProperties: pulumi.decodeOptionalObjectInput(
        map['redisConnectionProperties'],
        GoldengateConnectionPropertiesRedisConnectionProperties.fromMap,
      ),
      routingMethod: pulumi.decodeOptionalInput(
        map['routingMethod'],
        pulumi.decodeString,
      ),
      snowflakeConnectionProperties: pulumi.decodeOptionalObjectInput(
        map['snowflakeConnectionProperties'],
        GoldengateConnectionPropertiesSnowflakeConnectionProperties.fromMap,
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
