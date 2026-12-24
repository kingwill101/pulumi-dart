// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'evaluation_job_inference_config_rag_config_knowledge_base_config.dart';
import 'evaluation_job_inference_config_rag_config_precomputed_rag_source_config.dart';

class const EvaluationJobInferenceConfigRagConfig({
  /// Amazon Bedrock knowledge base. See `knowledgeBaseConfig` Block below.
  final pulumi.Input<EvaluationJobInferenceConfigRagConfigKnowledgeBaseConfig?>?
  knowledgeBaseConfig,

  /// RAG source where you provide your own precomputed inference response data. See `precomputedRagSourceConfig` Block below.
  final pulumi.Input<
    EvaluationJobInferenceConfigRagConfigPrecomputedRagSourceConfig?
  >?
  precomputedRagSourceConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'knowledgeBaseConfig':
          ?pulumi.Input.mapOptionalInputValue<
            EvaluationJobInferenceConfigRagConfigKnowledgeBaseConfig,
            Map<String, dynamic>
          >(knowledgeBaseConfig, (value) => value.toMap()),
      'precomputedRagSourceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            EvaluationJobInferenceConfigRagConfigPrecomputedRagSourceConfig,
            Map<String, dynamic>
          >(precomputedRagSourceConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      knowledgeBaseConfig: pulumi.decodeOptionalObjectInput(
        map['knowledgeBaseConfig'],
        EvaluationJobInferenceConfigRagConfigKnowledgeBaseConfig.fromMap,
      ),
      precomputedRagSourceConfig: pulumi.decodeOptionalObjectInput(
        map['precomputedRagSourceConfig'],
        EvaluationJobInferenceConfigRagConfigPrecomputedRagSourceConfig.fromMap,
      ),
    );
  }
}
