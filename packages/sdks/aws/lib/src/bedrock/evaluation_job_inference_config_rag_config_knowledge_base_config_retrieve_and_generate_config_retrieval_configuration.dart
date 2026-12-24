// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'evaluation_job_inference_config_rag_config_knowledge_base_config_retrieve_and_generate_config_retrieval_configuration_vector_search_configuration.dart';

class const EvaluationJobInferenceConfigRagConfigKnowledgeBaseConfigRetrieveAndGenerateConfigRetrievalConfiguration({
  /// Vector search configuration. See `vectorSearchConfiguration` Block below.
  required final pulumi.Input<
    EvaluationJobInferenceConfigRagConfigKnowledgeBaseConfigRetrieveAndGenerateConfigRetrievalConfigurationVectorSearchConfiguration
  >
  vectorSearchConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'vectorSearchConfiguration':
          pulumi.Input.mapInputValue<
            EvaluationJobInferenceConfigRagConfigKnowledgeBaseConfigRetrieveAndGenerateConfigRetrievalConfigurationVectorSearchConfiguration,
            Map<String, dynamic>
          >(vectorSearchConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vectorSearchConfiguration: pulumi.decodeObjectInput(
        map['vectorSearchConfiguration'],
        EvaluationJobInferenceConfigRagConfigKnowledgeBaseConfigRetrieveAndGenerateConfigRetrievalConfigurationVectorSearchConfiguration
            .fromMap,
      ),
    );
  }
}
