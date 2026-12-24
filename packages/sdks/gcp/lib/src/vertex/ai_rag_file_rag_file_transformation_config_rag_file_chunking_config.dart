// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_rag_file_rag_file_transformation_config_rag_file_chunking_config_fixed_length_chunking.dart';

class const AiRagFileRagFileTransformationConfigRagFileChunkingConfig({
  /// The fixed length chunking config.
  /// Structure is documented below.
  final pulumi.Input<
    AiRagFileRagFileTransformationConfigRagFileChunkingConfigFixedLengthChunking?
  >?
  fixedLengthChunking,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fixedLengthChunking':
          ?pulumi.Input.mapOptionalInputValue<
            AiRagFileRagFileTransformationConfigRagFileChunkingConfigFixedLengthChunking,
            Map<String, dynamic>
          >(fixedLengthChunking, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fixedLengthChunking: pulumi.decodeOptionalObjectInput(
        map['fixedLengthChunking'],
        AiRagFileRagFileTransformationConfigRagFileChunkingConfigFixedLengthChunking
            .fromMap,
      ),
    );
  }
}
