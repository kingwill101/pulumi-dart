// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_rag_file_rag_file_parsing_config_layout_parser.dart';
import 'ai_rag_file_rag_file_parsing_config_llm_parser.dart';

class const AiRagFileRagFileParsingConfig({
  /// The Document AI Layout Parser to use for the file.
  /// Structure is documented below.
  final pulumi.Input<AiRagFileRagFileParsingConfigLayoutParser?>? layoutParser,

  /// The LLM parser to use for the file.
  /// Structure is documented below.
  final pulumi.Input<AiRagFileRagFileParsingConfigLlmParser?>? llmParser,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'layoutParser':
          ?pulumi.Input.mapOptionalInputValue<
            AiRagFileRagFileParsingConfigLayoutParser,
            Map<String, dynamic>
          >(layoutParser, (value) => value.toMap()),
      'llmParser':
          ?pulumi.Input.mapOptionalInputValue<
            AiRagFileRagFileParsingConfigLlmParser,
            Map<String, dynamic>
          >(llmParser, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      layoutParser: pulumi.decodeOptionalObjectInput(
        map['layoutParser'],
        AiRagFileRagFileParsingConfigLayoutParser.fromMap,
      ),
      llmParser: pulumi.decodeOptionalObjectInput(
        map['llmParser'],
        AiRagFileRagFileParsingConfigLlmParser.fromMap,
      ),
    );
  }
}
