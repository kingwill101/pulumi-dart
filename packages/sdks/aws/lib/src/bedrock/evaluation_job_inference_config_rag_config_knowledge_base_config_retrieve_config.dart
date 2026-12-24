// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'evaluation_job_inference_config_rag_config_knowledge_base_config_retrieve_config_knowledge_base_retrieval_configuration.dart';

class const EvaluationJobInferenceConfigRagConfigKnowledgeBaseConfigRetrieveConfig({
  /// Identifier of the knowledge base.
  required final pulumi.Input<String> knowledgeBaseId,

  /// Knowledge base retrieval configuration. See `knowledgeBaseRetrievalConfiguration` Block below.
  final pulumi.Input<
    EvaluationJobInferenceConfigRagConfigKnowledgeBaseConfigRetrieveConfigKnowledgeBaseRetrievalConfiguration?
  >?
  knowledgeBaseRetrievalConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'knowledgeBaseId': knowledgeBaseId,
      'knowledgeBaseRetrievalConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            EvaluationJobInferenceConfigRagConfigKnowledgeBaseConfigRetrieveConfigKnowledgeBaseRetrievalConfiguration,
            Map<String, dynamic>
          >(knowledgeBaseRetrievalConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      knowledgeBaseId: pulumi.decodeInput(
        map['knowledgeBaseId'],
        pulumi.decodeString,
      ),
      knowledgeBaseRetrievalConfiguration: pulumi.decodeOptionalObjectInput(
        map['knowledgeBaseRetrievalConfiguration'],
        EvaluationJobInferenceConfigRagConfigKnowledgeBaseConfigRetrieveConfigKnowledgeBaseRetrievalConfiguration
            .fromMap,
      ),
    );
  }
}
