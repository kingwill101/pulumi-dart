// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2models_intent_qna_intent_configuration_data_source_configuration_bedrock_knowledge_store_configuration_exact_response_fields.dart';

class const V2modelsIntentQnaIntentConfigurationDataSourceConfigurationBedrockKnowledgeStoreConfiguration({
  /// ARN of the Bedrock Knowledge Base.
  required final pulumi.Input<String> bedrockKnowledgeBaseArn,

  /// Whether to return exact responses from the knowledge base. Defaults to `false`.
  final pulumi.Input<bool?>? exactResponse,

  /// Configuration block for exact response fields. See `exactResponseFields`.
  final pulumi.Input<
    V2modelsIntentQnaIntentConfigurationDataSourceConfigurationBedrockKnowledgeStoreConfigurationExactResponseFields?
  >?
  exactResponseFields,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bedrockKnowledgeBaseArn': bedrockKnowledgeBaseArn,
      'exactResponse': ?exactResponse,
      'exactResponseFields':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentQnaIntentConfigurationDataSourceConfigurationBedrockKnowledgeStoreConfigurationExactResponseFields,
            Map<String, dynamic>
          >(exactResponseFields, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bedrockKnowledgeBaseArn: pulumi.decodeInput(
        map['bedrockKnowledgeBaseArn'],
        pulumi.decodeString,
      ),
      exactResponse: pulumi.decodeOptionalInput(
        map['exactResponse'],
        pulumi.decodeBool,
      ),
      exactResponseFields: pulumi.decodeOptionalObjectInput(
        map['exactResponseFields'],
        V2modelsIntentQnaIntentConfigurationDataSourceConfigurationBedrockKnowledgeStoreConfigurationExactResponseFields
            .fromMap,
      ),
    );
  }
}
