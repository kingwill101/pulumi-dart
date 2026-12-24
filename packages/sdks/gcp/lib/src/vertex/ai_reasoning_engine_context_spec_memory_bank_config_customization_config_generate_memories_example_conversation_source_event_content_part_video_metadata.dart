// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigGenerateMemoriesExampleConversationSourceEventContentPartVideoMetadata({
  /// The end offset of the video.
  final pulumi.Input<String?>? endOffset,

  /// The start offset of the video.
  final pulumi.Input<String?>? startOffset,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endOffset': ?endOffset,
      'startOffset': ?startOffset,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endOffset: pulumi.decodeOptionalInput(
        map['endOffset'],
        pulumi.decodeString,
      ),
      startOffset: pulumi.decodeOptionalInput(
        map['startOffset'],
        pulumi.decodeString,
      ),
    );
  }
}
