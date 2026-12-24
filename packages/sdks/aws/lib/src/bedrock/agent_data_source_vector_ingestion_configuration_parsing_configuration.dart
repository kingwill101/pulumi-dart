// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_data_source_vector_ingestion_configuration_parsing_configuration_bedrock_data_automation_configuration.dart';
import 'agent_data_source_vector_ingestion_configuration_parsing_configuration_bedrock_foundation_model_configuration.dart';

class const AgentDataSourceVectorIngestionConfigurationParsingConfiguration({
  /// Settings for using Amazon Bedrock Data Automation to parse documents. See `bedrockDataAutomationConfiguration` Block for details.
  final pulumi.Input<
    AgentDataSourceVectorIngestionConfigurationParsingConfigurationBedrockDataAutomationConfiguration?
  >?
  bedrockDataAutomationConfiguration,

  /// Settings for a foundation model used to parse documents in a data source. See `bedrockFoundationModelConfiguration` Block for details.
  final pulumi.Input<
    AgentDataSourceVectorIngestionConfigurationParsingConfigurationBedrockFoundationModelConfiguration?
  >?
  bedrockFoundationModelConfiguration,

  /// Parsing strategy to use. Valid values: `BEDROCK_FOUNDATION_MODEL`, `BEDROCK_DATA_AUTOMATION`, `SMART_PARSING`, `MULTI_MODAL_EMBEDDINGS`.
  required final pulumi.Input<String> parsingStrategy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bedrockDataAutomationConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentDataSourceVectorIngestionConfigurationParsingConfigurationBedrockDataAutomationConfiguration,
            Map<String, dynamic>
          >(bedrockDataAutomationConfiguration, (value) => value.toMap()),
      'bedrockFoundationModelConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentDataSourceVectorIngestionConfigurationParsingConfigurationBedrockFoundationModelConfiguration,
            Map<String, dynamic>
          >(bedrockFoundationModelConfiguration, (value) => value.toMap()),
      'parsingStrategy': parsingStrategy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bedrockDataAutomationConfiguration: pulumi.decodeOptionalObjectInput(
        map['bedrockDataAutomationConfiguration'],
        AgentDataSourceVectorIngestionConfigurationParsingConfigurationBedrockDataAutomationConfiguration
            .fromMap,
      ),
      bedrockFoundationModelConfiguration: pulumi.decodeOptionalObjectInput(
        map['bedrockFoundationModelConfiguration'],
        AgentDataSourceVectorIngestionConfigurationParsingConfigurationBedrockFoundationModelConfiguration
            .fromMap,
      ),
      parsingStrategy: pulumi.decodeInput(
        map['parsingStrategy'],
        pulumi.decodeString,
      ),
    );
  }
}
