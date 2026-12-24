// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_rag_corpus_vector_db_config_api_auth_api_key_config.dart';

class const AiRagCorpusVectorDbConfigApiAuth({
  /// The API secret.
  /// Structure is documented below.
  final pulumi.Input<AiRagCorpusVectorDbConfigApiAuthApiKeyConfig?>?
  apiKeyConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKeyConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AiRagCorpusVectorDbConfigApiAuthApiKeyConfig,
            Map<String, dynamic>
          >(apiKeyConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKeyConfig: pulumi.decodeOptionalObjectInput(
        map['apiKeyConfig'],
        AiRagCorpusVectorDbConfigApiAuthApiKeyConfig.fromMap,
      ),
    );
  }
}
