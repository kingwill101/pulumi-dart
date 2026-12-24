// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_rag_file_rag_file_transformation_config_rag_file_chunking_config.dart';

class const AiRagFileRagFileTransformationConfig({
  /// The chunking config for the file.
  /// Structure is documented below.
  final pulumi.Input<
    AiRagFileRagFileTransformationConfigRagFileChunkingConfig?
  >?
  ragFileChunkingConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ragFileChunkingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AiRagFileRagFileTransformationConfigRagFileChunkingConfig,
            Map<String, dynamic>
          >(ragFileChunkingConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ragFileChunkingConfig: pulumi.decodeOptionalObjectInput(
        map['ragFileChunkingConfig'],
        AiRagFileRagFileTransformationConfigRagFileChunkingConfig.fromMap,
      ),
    );
  }
}
