// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Conversation summarization suggestion data.
class const GoogleCloudContactcenterinsightsV1ConversationSummarizationSuggestionDataResponse({
  /// The name of the answer record. Format: projects/{project}/locations/{location}/answerRecords/{answer_record}
  required final pulumi.Input<String> answerRecord,

  /// The confidence score of the summarization.
  required final pulumi.Input<double> confidence,

  /// The name of the model that generates this summary. Format: projects/{project}/locations/{location}/conversationModels/{conversation_model}
  required final pulumi.Input<String> conversationModel,

  /// A map that contains metadata about the summarization and the document from which it originates.
  required final pulumi.Input<Map<String, String>> metadata,

  /// The summarization content that is concatenated into one string.
  required final pulumi.Input<String> text,

  /// The summarization content that is divided into sections. The key is the section's name and the value is the section's content. There is no specific format for the key or value.
  required final pulumi.Input<Map<String, String>> textSections,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'answerRecord': answerRecord,
      'confidence': confidence,
      'conversationModel': conversationModel,
      'metadata': metadata,
      'text': text,
      'textSections': textSections,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      answerRecord: pulumi.decodeInput(
        map['answerRecord'],
        pulumi.decodeString,
      ),
      confidence: pulumi.decodeInput(map['confidence'], pulumi.decodeNumber),
      conversationModel: pulumi.decodeInput(
        map['conversationModel'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      text: pulumi.decodeInput(map['text'], pulumi.decodeString),
      textSections: pulumi.decodeInput(
        map['textSections'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
