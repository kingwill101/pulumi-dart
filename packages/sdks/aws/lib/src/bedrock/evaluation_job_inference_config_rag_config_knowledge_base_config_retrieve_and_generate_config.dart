// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'evaluation_job_inference_config_rag_config_knowledge_base_config_retrieve_and_generate_config_retrieval_configuration.dart';

class const EvaluationJobInferenceConfigRagConfigKnowledgeBaseConfigRetrieveAndGenerateConfig({
  /// Identifier of the knowledge base.
  required final pulumi.Input<String> knowledgeBaseId,

  /// ARN of the foundation model, or inference profile, used to generate responses.
  required final pulumi.Input<String> modelArn,

  /// Knowledge base retrieval configuration. See `retrievalConfiguration` Block below.
  final pulumi.Input<
    EvaluationJobInferenceConfigRagConfigKnowledgeBaseConfigRetrieveAndGenerateConfigRetrievalConfiguration?
  >?
  retrievalConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'knowledgeBaseId': knowledgeBaseId,
      'modelArn': modelArn,
      'retrievalConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            EvaluationJobInferenceConfigRagConfigKnowledgeBaseConfigRetrieveAndGenerateConfigRetrievalConfiguration,
            Map<String, dynamic>
          >(retrievalConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      knowledgeBaseId: pulumi.decodeInput(
        map['knowledgeBaseId'],
        pulumi.decodeString,
      ),
      modelArn: pulumi.decodeInput(map['modelArn'], pulumi.decodeString),
      retrievalConfiguration: pulumi.decodeOptionalObjectInput(
        map['retrievalConfiguration'],
        EvaluationJobInferenceConfigRagConfigKnowledgeBaseConfigRetrieveAndGenerateConfigRetrievalConfiguration
            .fromMap,
      ),
    );
  }
}
