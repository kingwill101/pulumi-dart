// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2models_intent_qna_intent_configuration_data_source_configuration_bedrock_knowledge_store_configuration.dart';
import 'v2models_intent_qna_intent_configuration_data_source_configuration_kendra_configuration.dart';
import 'v2models_intent_qna_intent_configuration_data_source_configuration_opensearch_configuration.dart';

class const V2modelsIntentQnaIntentConfigurationDataSourceConfiguration({
  /// Configuration block for Amazon Bedrock Knowledge Base as a data source. See `bedrockKnowledgeStoreConfiguration`.
  final pulumi.Input<
    V2modelsIntentQnaIntentConfigurationDataSourceConfigurationBedrockKnowledgeStoreConfiguration?
  >?
  bedrockKnowledgeStoreConfiguration,

  /// Configuration block for Amazon Kendra as a data source. See `kendraConfiguration`.
  final pulumi.Input<
    V2modelsIntentQnaIntentConfigurationDataSourceConfigurationKendraConfiguration?
  >?
  kendraConfiguration,

  /// Configuration block for OpenSearch as a data source. See `opensearchConfiguration`.
  final pulumi.Input<
    V2modelsIntentQnaIntentConfigurationDataSourceConfigurationOpensearchConfiguration?
  >?
  opensearchConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bedrockKnowledgeStoreConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentQnaIntentConfigurationDataSourceConfigurationBedrockKnowledgeStoreConfiguration,
            Map<String, dynamic>
          >(bedrockKnowledgeStoreConfiguration, (value) => value.toMap()),
      'kendraConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentQnaIntentConfigurationDataSourceConfigurationKendraConfiguration,
            Map<String, dynamic>
          >(kendraConfiguration, (value) => value.toMap()),
      'opensearchConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentQnaIntentConfigurationDataSourceConfigurationOpensearchConfiguration,
            Map<String, dynamic>
          >(opensearchConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bedrockKnowledgeStoreConfiguration: pulumi.decodeOptionalObjectInput(
        map['bedrockKnowledgeStoreConfiguration'],
        V2modelsIntentQnaIntentConfigurationDataSourceConfigurationBedrockKnowledgeStoreConfiguration
            .fromMap,
      ),
      kendraConfiguration: pulumi.decodeOptionalObjectInput(
        map['kendraConfiguration'],
        V2modelsIntentQnaIntentConfigurationDataSourceConfigurationKendraConfiguration
            .fromMap,
      ),
      opensearchConfiguration: pulumi.decodeOptionalObjectInput(
        map['opensearchConfiguration'],
        V2modelsIntentQnaIntentConfigurationDataSourceConfigurationOpensearchConfiguration
            .fromMap,
      ),
    );
  }
}
