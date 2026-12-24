// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_data_source_vector_ingestion_configuration_context_enrichment_configuration_bedrock_foundation_model_configuration_enrichment_strategy_configuration.dart';

class const AgentDataSourceVectorIngestionConfigurationContextEnrichmentConfigurationBedrockFoundationModelConfiguration({
  /// Strategy used to enrich the context of data source documents. See `context_enrichment_configuration.bedrock_foundation_model_configuration.enrichment_strategy_configuration` Block for details.
  required final pulumi.Input<
    AgentDataSourceVectorIngestionConfigurationContextEnrichmentConfigurationBedrockFoundationModelConfigurationEnrichmentStrategyConfiguration
  >
  enrichmentStrategyConfiguration,

  /// ARN of the model used to parse documents.
  required final pulumi.Input<String> modelArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enrichmentStrategyConfiguration':
          pulumi.Input.mapInputValue<
            AgentDataSourceVectorIngestionConfigurationContextEnrichmentConfigurationBedrockFoundationModelConfigurationEnrichmentStrategyConfiguration,
            Map<String, dynamic>
          >(enrichmentStrategyConfiguration, (value) => value.toMap()),
      'modelArn': modelArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enrichmentStrategyConfiguration: pulumi.decodeObjectInput(
        map['enrichmentStrategyConfiguration'],
        AgentDataSourceVectorIngestionConfigurationContextEnrichmentConfigurationBedrockFoundationModelConfigurationEnrichmentStrategyConfiguration
            .fromMap,
      ),
      modelArn: pulumi.decodeInput(map['modelArn'], pulumi.decodeString),
    );
  }
}
