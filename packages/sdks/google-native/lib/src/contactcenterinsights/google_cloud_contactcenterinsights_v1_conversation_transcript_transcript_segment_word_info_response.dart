// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Word-level info for words in a transcript.
class const GoogleCloudContactcenterinsightsV1ConversationTranscriptTranscriptSegmentWordInfoResponse({
  /// A confidence estimate between 0.0 and 1.0 of the fidelity of this word. A default value of 0.0 indicates that the value is unset.
  required final pulumi.Input<double> confidence,

  /// Time offset of the end of this word relative to the beginning of the total conversation.
  required final pulumi.Input<String> endOffset,

  /// Time offset of the start of this word relative to the beginning of the total conversation.
  required final pulumi.Input<String> startOffset,

  /// The word itself. Includes punctuation marks that surround the word.
  required final pulumi.Input<String> word,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'confidence': confidence,
      'endOffset': endOffset,
      'startOffset': startOffset,
      'word': word,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      confidence: pulumi.decodeInput(map['confidence'], pulumi.decodeNumber),
      endOffset: pulumi.decodeInput(map['endOffset'], pulumi.decodeString),
      startOffset: pulumi.decodeInput(map['startOffset'], pulumi.decodeString),
      word: pulumi.decodeInput(map['word'], pulumi.decodeString),
    );
  }
}
