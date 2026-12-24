// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_knowledge_base_knowledge_base_configuration_kendra_knowledge_base_configuration.dart';
import 'agent_knowledge_base_knowledge_base_configuration_managed_knowledge_base_configuration.dart';
import 'agent_knowledge_base_knowledge_base_configuration_sql_knowledge_base_configuration.dart';
import 'agent_knowledge_base_knowledge_base_configuration_vector_knowledge_base_configuration.dart';

class const AgentKnowledgeBaseKnowledgeBaseConfiguration({
  /// Settings for an Amazon Kendra knowledge base. See `kendraKnowledgeBaseConfiguration` Block for details.
  final pulumi.Input<
    AgentKnowledgeBaseKnowledgeBaseConfigurationKendraKnowledgeBaseConfiguration?
  >?
  kendraKnowledgeBaseConfiguration,

  /// Settings for a managed knowledge base where Amazon Bedrock manages the vector store. See `managedKnowledgeBaseConfiguration` Block for details.
  final pulumi.Input<
    AgentKnowledgeBaseKnowledgeBaseConfigurationManagedKnowledgeBaseConfiguration?
  >?
  managedKnowledgeBaseConfiguration,

  /// Configurations for a knowledge base connected to an SQL database. See `sqlKnowledgeBaseConfiguration` Block for details.
  final pulumi.Input<
    AgentKnowledgeBaseKnowledgeBaseConfigurationSqlKnowledgeBaseConfiguration?
  >?
  sqlKnowledgeBaseConfiguration,

  /// Type of data that the data source is converted into for the knowledge base. Valid Values: `VECTOR`, `KENDRA`, `SQL`, `MANAGED`.
  required final pulumi.Input<String> type,

  /// Details about the model that's used to convert the data source into vector embeddings. See `vectorKnowledgeBaseConfiguration` Block for details.
  final pulumi.Input<
    AgentKnowledgeBaseKnowledgeBaseConfigurationVectorKnowledgeBaseConfiguration?
  >?
  vectorKnowledgeBaseConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kendraKnowledgeBaseConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentKnowledgeBaseKnowledgeBaseConfigurationKendraKnowledgeBaseConfiguration,
            Map<String, dynamic>
          >(kendraKnowledgeBaseConfiguration, (value) => value.toMap()),
      'managedKnowledgeBaseConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentKnowledgeBaseKnowledgeBaseConfigurationManagedKnowledgeBaseConfiguration,
            Map<String, dynamic>
          >(managedKnowledgeBaseConfiguration, (value) => value.toMap()),
      'sqlKnowledgeBaseConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentKnowledgeBaseKnowledgeBaseConfigurationSqlKnowledgeBaseConfiguration,
            Map<String, dynamic>
          >(sqlKnowledgeBaseConfiguration, (value) => value.toMap()),
      'type': type,
      'vectorKnowledgeBaseConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentKnowledgeBaseKnowledgeBaseConfigurationVectorKnowledgeBaseConfiguration,
            Map<String, dynamic>
          >(vectorKnowledgeBaseConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kendraKnowledgeBaseConfiguration: pulumi.decodeOptionalObjectInput(
        map['kendraKnowledgeBaseConfiguration'],
        AgentKnowledgeBaseKnowledgeBaseConfigurationKendraKnowledgeBaseConfiguration
            .fromMap,
      ),
      managedKnowledgeBaseConfiguration: pulumi.decodeOptionalObjectInput(
        map['managedKnowledgeBaseConfiguration'],
        AgentKnowledgeBaseKnowledgeBaseConfigurationManagedKnowledgeBaseConfiguration
            .fromMap,
      ),
      sqlKnowledgeBaseConfiguration: pulumi.decodeOptionalObjectInput(
        map['sqlKnowledgeBaseConfiguration'],
        AgentKnowledgeBaseKnowledgeBaseConfigurationSqlKnowledgeBaseConfiguration
            .fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      vectorKnowledgeBaseConfiguration: pulumi.decodeOptionalObjectInput(
        map['vectorKnowledgeBaseConfiguration'],
        AgentKnowledgeBaseKnowledgeBaseConfigurationVectorKnowledgeBaseConfiguration
            .fromMap,
      ),
    );
  }
}
