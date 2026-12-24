// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_knowledge_base_storage_configuration_mongo_db_atlas_configuration.dart';
import 'agent_knowledge_base_storage_configuration_neptune_analytics_configuration.dart';
import 'agent_knowledge_base_storage_configuration_opensearch_managed_cluster_configuration.dart';
import 'agent_knowledge_base_storage_configuration_opensearch_serverless_configuration.dart';
import 'agent_knowledge_base_storage_configuration_pinecone_configuration.dart';
import 'agent_knowledge_base_storage_configuration_rds_configuration.dart';
import 'agent_knowledge_base_storage_configuration_redis_enterprise_cloud_configuration.dart';
import 'agent_knowledge_base_storage_configuration_s3_vectors_configuration.dart';

class const AgentKnowledgeBaseStorageConfiguration({
  /// Storage configuration of the knowledge base in MongoDB Atlas. See `mongoDbAtlasConfiguration` Block for details.
  final pulumi.Input<
    AgentKnowledgeBaseStorageConfigurationMongoDbAtlasConfiguration?
  >?
  mongoDbAtlasConfiguration,

  /// Storage configuration of the knowledge base in Amazon Neptune Analytics. See `neptuneAnalyticsConfiguration` Block for details.
  final pulumi.Input<
    AgentKnowledgeBaseStorageConfigurationNeptuneAnalyticsConfiguration?
  >?
  neptuneAnalyticsConfiguration,

  /// Storage configuration of the knowledge base in Amazon OpenSearch Service Managed Cluster. See `opensearchManagedClusterConfiguration` Block for details.
  final pulumi.Input<
    AgentKnowledgeBaseStorageConfigurationOpensearchManagedClusterConfiguration?
  >?
  opensearchManagedClusterConfiguration,

  /// Storage configuration of the knowledge base in Amazon OpenSearch Service Serverless. See `opensearchServerlessConfiguration` Block for details.
  final pulumi.Input<
    AgentKnowledgeBaseStorageConfigurationOpensearchServerlessConfiguration?
  >?
  opensearchServerlessConfiguration,

  /// Storage configuration of the knowledge base in Pinecone. See `pineconeConfiguration` Block for details.
  final pulumi.Input<
    AgentKnowledgeBaseStorageConfigurationPineconeConfiguration?
  >?
  pineconeConfiguration,

  /// Details about the storage configuration of the knowledge base in Amazon RDS. For more information, see [Create a vector index in Amazon RDS](https://docs.aws.amazon.com/bedrock/latest/userguide/knowledge-base-setup.html). See `rdsConfiguration` Block for details.
  final pulumi.Input<AgentKnowledgeBaseStorageConfigurationRdsConfiguration?>?
  rdsConfiguration,

  /// Storage configuration of the knowledge base in Redis Enterprise Cloud. See `redisEnterpriseCloudConfiguration` Block for details.
  final pulumi.Input<
    AgentKnowledgeBaseStorageConfigurationRedisEnterpriseCloudConfiguration?
  >?
  redisEnterpriseCloudConfiguration,

  /// Storage configuration of the knowledge base in Amazon S3 Vectors. See `s3VectorsConfiguration` Block for details.
  final pulumi.Input<
    AgentKnowledgeBaseStorageConfigurationS3VectorsConfiguration?
  >?
  s3VectorsConfiguration,

  /// Vector store service in which the knowledge base is stored. Valid Values: `MONGO_DB_ATLAS`, `OPENSEARCH_SERVERLESS`, `OPENSEARCH_MANAGED_CLUSTER`, `PINECONE`, `REDIS_ENTERPRISE_CLOUD`, `RDS`, `S3_VECTORS`, `NEPTUNE_ANALYTICS`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mongoDbAtlasConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentKnowledgeBaseStorageConfigurationMongoDbAtlasConfiguration,
            Map<String, dynamic>
          >(mongoDbAtlasConfiguration, (value) => value.toMap()),
      'neptuneAnalyticsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentKnowledgeBaseStorageConfigurationNeptuneAnalyticsConfiguration,
            Map<String, dynamic>
          >(neptuneAnalyticsConfiguration, (value) => value.toMap()),
      'opensearchManagedClusterConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentKnowledgeBaseStorageConfigurationOpensearchManagedClusterConfiguration,
            Map<String, dynamic>
          >(opensearchManagedClusterConfiguration, (value) => value.toMap()),
      'opensearchServerlessConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentKnowledgeBaseStorageConfigurationOpensearchServerlessConfiguration,
            Map<String, dynamic>
          >(opensearchServerlessConfiguration, (value) => value.toMap()),
      'pineconeConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentKnowledgeBaseStorageConfigurationPineconeConfiguration,
            Map<String, dynamic>
          >(pineconeConfiguration, (value) => value.toMap()),
      'rdsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentKnowledgeBaseStorageConfigurationRdsConfiguration,
            Map<String, dynamic>
          >(rdsConfiguration, (value) => value.toMap()),
      'redisEnterpriseCloudConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentKnowledgeBaseStorageConfigurationRedisEnterpriseCloudConfiguration,
            Map<String, dynamic>
          >(redisEnterpriseCloudConfiguration, (value) => value.toMap()),
      's3VectorsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentKnowledgeBaseStorageConfigurationS3VectorsConfiguration,
            Map<String, dynamic>
          >(s3VectorsConfiguration, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mongoDbAtlasConfiguration: pulumi.decodeOptionalObjectInput(
        map['mongoDbAtlasConfiguration'],
        AgentKnowledgeBaseStorageConfigurationMongoDbAtlasConfiguration.fromMap,
      ),
      neptuneAnalyticsConfiguration: pulumi.decodeOptionalObjectInput(
        map['neptuneAnalyticsConfiguration'],
        AgentKnowledgeBaseStorageConfigurationNeptuneAnalyticsConfiguration
            .fromMap,
      ),
      opensearchManagedClusterConfiguration: pulumi.decodeOptionalObjectInput(
        map['opensearchManagedClusterConfiguration'],
        AgentKnowledgeBaseStorageConfigurationOpensearchManagedClusterConfiguration
            .fromMap,
      ),
      opensearchServerlessConfiguration: pulumi.decodeOptionalObjectInput(
        map['opensearchServerlessConfiguration'],
        AgentKnowledgeBaseStorageConfigurationOpensearchServerlessConfiguration
            .fromMap,
      ),
      pineconeConfiguration: pulumi.decodeOptionalObjectInput(
        map['pineconeConfiguration'],
        AgentKnowledgeBaseStorageConfigurationPineconeConfiguration.fromMap,
      ),
      rdsConfiguration: pulumi.decodeOptionalObjectInput(
        map['rdsConfiguration'],
        AgentKnowledgeBaseStorageConfigurationRdsConfiguration.fromMap,
      ),
      redisEnterpriseCloudConfiguration: pulumi.decodeOptionalObjectInput(
        map['redisEnterpriseCloudConfiguration'],
        AgentKnowledgeBaseStorageConfigurationRedisEnterpriseCloudConfiguration
            .fromMap,
      ),
      s3VectorsConfiguration: pulumi.decodeOptionalObjectInput(
        map['s3VectorsConfiguration'],
        AgentKnowledgeBaseStorageConfigurationS3VectorsConfiguration.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
