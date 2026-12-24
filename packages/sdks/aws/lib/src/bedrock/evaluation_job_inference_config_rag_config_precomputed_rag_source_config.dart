// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'evaluation_job_inference_config_rag_config_precomputed_rag_source_config_retrieve_and_generate_source_config.dart';
import 'evaluation_job_inference_config_rag_config_precomputed_rag_source_config_retrieve_source_config.dart';

class const EvaluationJobInferenceConfigRagConfigPrecomputedRagSourceConfig({
  /// Configuration for retrieval with response generation. See `retrieveAndGenerateSourceConfig` Block below.
  final pulumi.Input<
    EvaluationJobInferenceConfigRagConfigPrecomputedRagSourceConfigRetrieveAndGenerateSourceConfig?
  >?
  retrieveAndGenerateSourceConfig,

  /// Configuration for retrieval only. See `retrieveSourceConfig` Block below.
  final pulumi.Input<
    EvaluationJobInferenceConfigRagConfigPrecomputedRagSourceConfigRetrieveSourceConfig?
  >?
  retrieveSourceConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'retrieveAndGenerateSourceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            EvaluationJobInferenceConfigRagConfigPrecomputedRagSourceConfigRetrieveAndGenerateSourceConfig,
            Map<String, dynamic>
          >(retrieveAndGenerateSourceConfig, (value) => value.toMap()),
      'retrieveSourceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            EvaluationJobInferenceConfigRagConfigPrecomputedRagSourceConfigRetrieveSourceConfig,
            Map<String, dynamic>
          >(retrieveSourceConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      retrieveAndGenerateSourceConfig: pulumi.decodeOptionalObjectInput(
        map['retrieveAndGenerateSourceConfig'],
        EvaluationJobInferenceConfigRagConfigPrecomputedRagSourceConfigRetrieveAndGenerateSourceConfig
            .fromMap,
      ),
      retrieveSourceConfig: pulumi.decodeOptionalObjectInput(
        map['retrieveSourceConfig'],
        EvaluationJobInferenceConfigRagConfigPrecomputedRagSourceConfigRetrieveSourceConfig
            .fromMap,
      ),
    );
  }
}
