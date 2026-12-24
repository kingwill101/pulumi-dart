// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_data_source_vector_ingestion_configuration_parsing_configuration_bedrock_foundation_model_configuration_parsing_prompt.dart';

class const AgentDataSourceVectorIngestionConfigurationParsingConfigurationBedrockFoundationModelConfiguration({
  /// ARN of the model used to parse documents.
  required final pulumi.Input<String> modelArn,

  /// Whether to enable parsing of multimodal data, including both text and images. Valid values: `MULTIMODAL`.
  final pulumi.Input<String?>? parsingModality,

  /// Instructions for interpreting the contents of the document. See `parsingPrompt` Block for details.
  final pulumi.Input<
    AgentDataSourceVectorIngestionConfigurationParsingConfigurationBedrockFoundationModelConfigurationParsingPrompt?
  >?
  parsingPrompt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'modelArn': modelArn,
      'parsingModality': ?parsingModality,
      'parsingPrompt':
          ?pulumi.Input.mapOptionalInputValue<
            AgentDataSourceVectorIngestionConfigurationParsingConfigurationBedrockFoundationModelConfigurationParsingPrompt,
            Map<String, dynamic>
          >(parsingPrompt, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      modelArn: pulumi.decodeInput(map['modelArn'], pulumi.decodeString),
      parsingModality: pulumi.decodeOptionalInput(
        map['parsingModality'],
        pulumi.decodeString,
      ),
      parsingPrompt: pulumi.decodeOptionalObjectInput(
        map['parsingPrompt'],
        AgentDataSourceVectorIngestionConfigurationParsingConfigurationBedrockFoundationModelConfigurationParsingPrompt
            .fromMap,
      ),
    );
  }
}
